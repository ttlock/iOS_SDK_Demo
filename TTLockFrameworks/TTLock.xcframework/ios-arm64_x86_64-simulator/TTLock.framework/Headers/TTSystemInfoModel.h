//
//  TTSystemInfoModel.h
//  TTLockSourceCodeDemo
//
//  Created by 王娟娟 on 2019/4/27.
//  Copyright © 2019 Sciener. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface TTSystemInfoModel : NSObject

@property (nonatomic,strong) NSString *modelNum;
@property (nonatomic,strong) NSString *hardwareRevision;
@property (nonatomic,strong) NSString *firmwareRevision;
// Matter Gateway
@property (nonatomic,strong) NSString *mtCode;
@property (nonatomic,strong) NSString *pinCode;
// NB IOT
@property (nonatomic,strong) NSString *nbOperator;
@property (nonatomic,strong) NSString *nbNodeId;
@property (nonatomic,strong) NSString *nbCardNumber;
@property (nonatomic,strong) NSString *nbRssi;
// The following is only for lock
@property (nonatomic, strong) NSString *lockData;
//support TTLockFeatureValuePasscodeKeyNumber
@property (nonatomic,strong) NSString *passcodeKeyNumber;
//support TTLockFeatureValueAuthCode
@property (nonatomic,strong) NSString *uuid;
@property (nonatomic,strong) NSString *authCode;

@end


@interface TTOpenTypeAttributes : NSObject

@property (nonatomic, assign) BOOL canOpenPrivacyLock;
@property (nonatomic, assign) BOOL canOpenOutOfWorkingTime;

@end


typedef NS_ENUM(NSInteger, TTWakeUpRuleType) {
    TTWakeUpRuleTypeFixedTime = 1,  // Fixed time, value is minutes 1~65535
    TTWakeUpRuleTypeInterval = 2,   // Interval, value is hours 1~24
};

@interface TTWakeUpRule : NSObject

@property (nonatomic, assign) TTWakeUpRuleType ruleType;
@property (nonatomic, assign) NSInteger value;

@end
