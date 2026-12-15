// Re-export xcframework modules so linking product "TTLock" exposes the real SDK APIs.
// Target name is TTLockWrapper on purpose — must not match module names TTLock / TTLockDFU.
@_exported import TTLock
@_exported import TTLockDFU
