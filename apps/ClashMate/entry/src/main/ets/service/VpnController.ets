import { common } from '@kit.AbilityKit';
import { VpnBridge } from './VpnBridge';
import { VpnSnapshot, VpnState } from './VpnState';
import { FormBridge } from './FormBridge';
import { ClashApi } from './ClashApi';

export class VpnController {
  // 状态文件是上次写下的快照：重装、强杀后 :vpn 进程已经退出，文件里却还是 connected。
  // 对外报“已连接”之前先确认内核的本地控制器还在，避免首页谎报运行中。
  static async reconcile(context: common.Context): Promise<VpnSnapshot> {
    const snapshot = VpnState.getSync(context);
    if (snapshot.state !== 'connected') {
      return snapshot;
    }
    for (let i = 0; i < 6; i++) {
      if (await ClashApi.alive()) {
        return snapshot;
      }
      await VpnState.wait(400);
    }
    VpnState.set(context, 'idle', '内核已退出');
    VpnController.publish(context, 'idle', '已断开', '连接');
    return VpnState.getSync(context);
  }

  static async start(context: common.Context): Promise<VpnSnapshot> {
    const current = await VpnController.reconcile(context);
    if (current.state === 'connected') {
      VpnController.publish(context, 'connected', '已连接', '断开');
      return current;
    }
    // 上一次启动失败后状态可能残留在 connecting，超过 12s 视为过期，允许重试
    if (current.state === 'connecting' && Date.now() - current.updatedAt < 12000) {
      VpnController.publish(context, 'connecting', '连接中', '请稍候');
      return current;
    }
    VpnState.set(context, 'connecting', '');
    VpnController.publish(context, 'connecting', '连接中', '请稍候');
    const called = await VpnBridge.start();
    if (!called) {
      const reason = VpnBridge.lastError.length > 0 ? `无法启动 VPN 组件(${VpnBridge.lastError})` : '无法启动 VPN 组件';
      VpnState.set(context, 'error', reason);
      VpnController.publish(context, 'error', '连接失败', '连接');
      return VpnState.getSync(context);
    }
    const snapshot = await VpnState.waitFor(context, ['connected', 'error'], 12000);
    if (snapshot.state === 'connected') {
      VpnController.publish(context, 'connected', '已连接', '断开');
    } else if (snapshot.state === 'error') {
      VpnController.publish(context, 'error', '连接失败', '连接');
    } else {
      // 等不到内核回调：把状态回滚，避免下次启动被 connecting 卡死
      VpnState.set(context, 'error', '内核启动超时');
      VpnController.publish(context, 'error', '连接失败', '连接');
      return VpnState.getSync(context);
    }
    return snapshot;
  }

  static async stop(context: common.Context): Promise<VpnSnapshot> {
    await VpnBridge.stop();
    VpnState.set(context, 'idle', '');
    VpnController.publish(context, 'idle', '已断开', '连接');
    return VpnState.getSync(context);
  }

  static publish(context: common.Context, status: string, stateText: string, actionText: string): void {
    FormBridge.updateState(context, status, stateText, '0 B', actionText).catch((error: Error) => {
      console.error(`publish card failed: ${error.message}`);
    });
  }
}
