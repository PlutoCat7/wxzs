# WXZS 复刻笔记

## 状态
- Theos + RootHide 工程可编译 (`make package`)。
- 已有: 配置中心 `WXConfig`、设置页(三指长按 1 秒打开)、防撤回 hook(**未在真机验证**)。
- 其余功能在 `WXConfig.m` 里是占位(设置页显示"尚未实现")。

## 原插件分析结论 (vxzs.deb / MiYou.dylib)
- 51 个自有类,全是 UI 与工具;微信 hook 经 ObjC runtime 完成,字符串加密 + 控制流平坦化,
  静态读不到具体 hook 点。线索见 `.analysis/wx_selectors.txt` (已 gitignore)。
- 已确认的微信私有符号(来自明文元数据): CMessageMgr(AddMsg:MsgWrap:, onRevokeMsg:, ForwardMsg:ToContact:,
  ForwardVoiceMsg:ToContact:, DelMsg:MsgList:), CMessageWrap(m_nsContent, m_uiMessageType, m_uiVoiceTime,
  m_nsFromUsr, m_nsToUsr, m_nsMsgSource), CContactMgr, MMServiceCenter(getService:), MMSessionInfo, FavoritesItem。

## 阻塞项
所有微信私有类的方法签名随版本变化。继续前需要目标微信版本的 class-dump
(需在越狱机上用解密后的 WeChat 二进制导出)。
