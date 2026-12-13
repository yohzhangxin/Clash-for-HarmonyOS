// 订阅里不一定带 external-controller，而 UI 的「代理」页固定走 127.0.0.1:9090 且不带 secret。
// 启动前统一改成这个地址，否则节点列表/延迟测速都是空的。
const CONTROLLER: string = 'external-controller: 127.0.0.1:9090';

// 只处理顶格键（列首无缩进），避免误删 proxies / proxy-groups 里的同名字段。
const STRIP_KEYS: string[] = ['external-controller', 'external-controller-tls', 'secret'];

export class ConfigPatcher {
  static ensureController(content: string): string {
    const out: string[] = [];
    for (const line of content.split('\n')) {
      if (line.length > 0 && line.trimStart().length === line.length) {
        const colon = line.indexOf(':');
        if (colon > 0 && STRIP_KEYS.indexOf(line.substring(0, colon).trim()) >= 0) {
          continue;
        }
      }
      out.push(line);
    }
    return `${CONTROLLER}\n` + out.join('\n');
  }
}
