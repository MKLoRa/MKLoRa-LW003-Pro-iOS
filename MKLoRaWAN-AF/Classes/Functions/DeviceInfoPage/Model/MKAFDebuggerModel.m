//
//  MKAFDebuggerModel.m
//  MKLoRaWAN-AF
//
//  Created by aa on 2026/11/22.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKAFDebuggerModel.h"

#import "MKAFCentralManager.h"
#import "MKLoRaLogDatabaseManager.h"

@interface MKAFDebuggerModel ()<mk_af_centralManagerLogDelegate>

@property (nonatomic, copy)void (^logBlock)(NSString *log);

@end

@implementation MKAFDebuggerModel

#pragma mark - MKLoRaDebuggerPageProtocol
- (void)fetchLogDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                     failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager readLocalLogsWithMacAddress:self.macAddress
                                             databaseName:@"MKAFLogDB"
                                                tableName:@"MKAFLogDataTable"
                                                 sucBlock:sucBlock
                                              failedBlock:failedBlock];
}

- (void)deleteAllLogsWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager deleteDatasWithMacAddress:self.macAddress
                                           databaseName:@"MKAFLogDB"
                                              tableName:@"MKAFLogDataTable"
                                               sucBlock:sucBlock
                                            failedBlock:failedBlock];
}

- (void)insertLogDatas:(NSArray<NSDictionary *> *)logList
            macAddress:(NSString *)macAddress
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager insertLogDatas:logList
                                  macAddress:macAddress
                                databaseName:@"MKAFLogDB"
                                   tableName:@"MKAFLogDataTable"
                                    sucBlock:sucBlock
                                 failedBlock:failedBlock];
}

- (void)startDebuggerModeWithLogBlock:(void (^)(NSString * _Nonnull))logBlock {
    self.logBlock = logBlock;
    [MKAFCentralManager shared].logDelegate = self;
    [[MKAFCentralManager shared] notifyLogData:YES];
}

- (void)stopDebuggerMode {
    self.logBlock = nil;
    [[MKAFCentralManager shared] notifyLogData:NO];
}

#pragma mark - mk_af_centralManagerLogDelegate
- (void)mk_af_receiveLog:(NSString *)deviceLog {
    if (!self.logBlock || deviceLog.length == 0) {
        return;
    }
    self.logBlock(deviceLog);
}

#pragma mark - getter
- (BOOL)isDeviceConnected {
    return ([MKAFCentralManager shared].connectStatus == mk_af_centralConnectStatusConnected);
}

#pragma mark - MKLoRaDebuggerPageProtocol optional
- (NSString *)debuggerModeStartNotificationName {
    return @"mk_af_startDebuggerMode";
}

- (NSString *)debuggerModeStopNotificationName {
    return @"mk_af_stopDebuggerMode";
}

- (NSString *)popToRootViewControllerNotificationName {
    return @"mk_af_popToRootViewControllerNotification";
}

- (NSString *)peripheralConnectStateChangedNotificationName {
    return mk_af_peripheralConnectStateChangedNotification;
}

@end
