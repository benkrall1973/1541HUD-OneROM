# 1541HUD Monitor USB plugin changelog

## 0.8.2.1

- Ported picoboot transport initialization to the v0.8.2 API.
- Retained exclusive CDC and the passive Monitor mailbox protocol.
- Kept the Monitor board in passive role; the composed firmware enables
  `standby` at boot and the firmware overlay rejects ROM-serving operation.

This custom transport does not include upstream USB 0.3.4 I2C support.
