## Developers Email list
ttlock-developers-email-list@googlegroups.com

## Development environment
Minimum iOS Target: iOS 15.0
<br>Minimum Xcode Version: Xcode 14

## Installation

### By Swift Package Manager

Package URL:`https://github.com/ttlock/iOS_SDK_Demo.git`

1. Xcode → **File → Add Package Dependencies…** → enter the URL above → add product **TTLock**.  
2. App target → Other Linker Flags → add `-ObjC` (skip if already present).  
3. Add `NSBluetoothAlwaysUsageDescription` to the app `Info.plist`.

### By Cocoapods

CocoaPods Trunk is read-only. Trunk installs are available **up to 3.7.0 only**. For newer versions, use SPM or Manual integration.

```ruby
use_frameworks!
target 'YourAppTargetName' do
  pod 'TTLock'      # Required
  pod 'TTLockDFU'   # Optional (device firmware upgrade)
end
```

Then run `pod install`. To pin the last Trunk release: `pod 'TTLock', '3.7.0'`.

### By Manually

1. Drag the frameworks into the project (Target → General → Frameworks, Libraries, and Embedded Content).  
2. Link Binary With Libraries → add `CoreBluetooth.framework`.  
3. Other Linker Flags → add `-ObjC` (skip if already present).  
4. Add the Bluetooth usage description to `Info.plist`.

## Introduction

### TTLock
TTLock has been designed to communicate with devices by mobile phone bluetooth.
<br>TTGateway supports second generation gateway.
<br>TTUtil provides methods to use specialValue and get type of lock.

### TTLockDFU (Device Firmware Upgrade)
TTLockDFU has been designed to make it easy to upgrade devices into your application by mobile phone bluetooth.


## Usage

### TTLock Usage
Initialize TTLock in the method{ didFinishLaunchingWithOptions} in AppDelegate (please do not call it in an asynchronous thread)

```objective-c
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {

     [TTLock setupBluetooth:^(TTBluetoothState state) {
        NSLog(@"##############  TTLock is working, bluetooth state: %ld  ##############",(long)state);
    }];
    return YES;
}
```
### Scene: Unlock 
```objective-c
 [TTLock controlLockWithControlAction:TTControlActionUnlock lockData:lockData success:^(long long lockTime, NSInteger electricQuantity, long long uniqueId) {
        NSLog(@"##############  Unlock successed power: %ld  ##############",(long)electricQuantity);
    } failure:^(TTError errorCode, NSString *errorMsg) {
        NSLog(@"##############  Unlock failed errorMsg: %@  ##############",errorMsg);
    }];
```
If you want to get log and set time immediately after unlocking, you can do the following:

```objective-c
- (void)unlockAndGetLogAndSetTime{

     //unlock
    [TTLock controlLockWithControlAction:TTControlActionUnlock lockData:lockData success:^(long long lockTime, NSInteger electricQuantity, long long uniqueId) {
        NSLog(@"##############  Unlock successed power: %ld  ##############",(long)electricQuantity);
    } failure:^(TTError errorCode, NSString *errorMsg) {
        NSLog(@"##############  Unlock failed errorMsg: %@  ##############",errorMsg);
    }];
    
     //get log
    [TTLock getOperationLogWithType:TTOperateLogTypeLatest lockData:lockData success:^(NSString *operateRecord) {
        NSLog(@"##############  Log: %@  ##############",operateRecord);
    } failure:^(TTError errorCode, NSString *errorMsg) {
        NSLog(@"##############  Get log failed errorMsg: %@  ##############",errorMsg);
    }];

     //set time
    long long timestamp = [[NSDate date] timeIntervalSince1970] * 1000;
    [TTLock setLockTimeWithTimestamp:timestamp lockData:lockData success:^{
        NSLog(@"##############  Set time successed  ##############");
    } failure:^(TTError errorCode, NSString *errorMsg) {
        NSLog(@"##############  Set time failed errorMsg: %@  ##############",errorMsg);
    }];
}

```
### How to use FeatureValue
```objective-c
 BOOL isSupportPasscode = [TTUtil isSupportFeature:TTLockFeatureValuePasscode lockData:_lockModel.lockData];
```
```objective-c
 BOOL isSupportICCard = [TTUtil isSupportFeature:TTLockFeatureValueICCard lockData:_lockModel.lockData];
```
```objective-c
 BOOL isSupportFingerprint = [TTUtil isSupportFeature:TTLockFeatureValueFingerprint lockData:_lockModel.lockData];
```
