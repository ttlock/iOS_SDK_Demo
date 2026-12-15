## Developers Email list
ttlock-developers-email-list@googlegroups.com

## Development environment
Minimum iOS Target: iOS 15.0
<br>Minimum Xcode Version: Xcode 14

## Installation

### By Swift Package Manager

Repository URL (same Git repo as the demo):

`https://github.com/ttlock/iOS_SDK_Demo.git` (use a version tag, e.g. `3.7.0`).

1. Xcode → **File → Add Package Dependencies…** → enter the URL above.  
2. Add product **TTLock** (one library: **TTLock** + **TTLockDFU** xcframeworks, and **NordicDFU** for firmware upgrade).  
3. In Swift use `import TTLock` / `import TTLockDFU` (Objective-C: `#import <TTLock/TTLock.h>`).  
4. **Important:** In your **app** target → Build Settings → Other Linker Flags, add `-ObjC` (skip if already present). SwiftPM cannot set this inside the package (`unsafeFlags` would block other projects from depending on TTLock).

### By Cocoapods

**Note:** CocoaPods Trunk is read-only. Official `pod 'TTLock'` / `pod 'TTLockDFU'` installs from Trunk are available **up to 3.7.0 only**. Versions **after 3.7.0** will not be published to Trunk — use **Swift Package Manager** (recommended) or Manual integration.

For **3.7.0 and earlier**, add the following to your Podfile:
<br>use_frameworks!
<br>target 'YourAppTargetName' do
<br>pod 'TTLock' #（Required）
<br>pod 'TTLockDFU'  #（Optional）（ If you need to upgrade devices into your application ）
<br>end

Second, pod install

To pin Trunk’s last release explicitly:
<br>`pod 'TTLock', '3.7.0'`
<br>`pod 'TTLockDFU', '3.7.0'`

### By Manually

1、Drag the corresponding frameworks into the project.(Check Target->General->Frameworks, Libraries and Embedded Content contains the frameworks）
<br>2、Find Target->Build Phases -> Link Binary With Libraries ,add CoreBluetooth.framework.
<br>3、Important! Find Target->Build Settings -> Linking -> Other Linker Flags ,add -ObjC（If it already exists, there is no need to add it.）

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
