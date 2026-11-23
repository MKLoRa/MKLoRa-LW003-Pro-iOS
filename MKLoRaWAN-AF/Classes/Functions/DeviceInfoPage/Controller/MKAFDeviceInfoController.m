//
//  MKAFDeviceInfoController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAFDeviceInfoController.h"

#import <MessageUI/MessageUI.h>

#import "MKMacroDefines.h"
#import "UIView+MKAdd.h"

#import "MKAFConnectModel.h"

#import "MKAFDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKAFUpdateModel.h"
#import "MKAFSelftestController.h"
#import "MKAFSelftestControllerV103.h"
#import "MKLoRaDebuggerController.h"
#import "MKAFDebuggerModel.h"
#import "MKAFBatteryConsumptionController.h"

@interface MKAFDeviceInfoController ()<MFMailComposeViewControllerDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKAFDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAFDeviceInfoModel alloc] init];
    }
    return self;
}

#pragma mark - MFMailComposeViewControllerDelegate
- (void)mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError *)error{
    switch (result) {
        case MFMailComposeResultCancelled:  //取消
            break;
        case MFMailComposeResultSaved:      //用户保存
            break;
        case MFMailComposeResultSent:       //用户点击发送
            [self.view showCentralToast:@"send success"];
            break;
        case MFMailComposeResultFailed: //用户尝试保存或发送邮件失败
            break;
        default:
            break;
    }
    [self dismissViewControllerAnimated:YES completion:nil];
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        vc.protocol = [[MKAFUpdateModel alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 5 && indexPath.row == 0) {
        //Battery Consumption Information
        MKAFBatteryConsumptionController *vc = [[MKAFBatteryConsumptionController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKAFDebuggerModel *debuggerModel = [[MKAFDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 7 && indexPath.row == 0) {
        //Decoder Export
        [self exportDecoder];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    UIViewController *vc = nil;
    if ([MKAFConnectModel shared].isV103Later) {
        vc = [[MKAFSelftestControllerV103 alloc] init];
    } else {
        vc = [[MKAFSelftestController alloc] init];
    }
    [self.navigationController pushViewController:vc animated:YES];
}

#pragma mark - export decoder
- (void)exportDecoder {
    [[MKHudManager share] showHUDWithTitle:@"Loading..." inView:self.view isPenetration:NO];
    MKAFDeviceInfoModel *dataModel = (MKAFDeviceInfoModel *)self.protocol;
    NSDictionary *parameters = @{
        @"iBeaconFlag": dataModel.beaconContent,
        @"EddystoneUIDFlag": dataModel.uidContent,
        @"EddystoneURLFlag": dataModel.urlContent,
        @"EddystoneTLMFlag": dataModel.tlmContent,
        @"BXPiBeaconFlag": dataModel.bxpBeaconContent,
        @"BXPDeviceInfoFlag": dataModel.bxpDeviceInfoContent,
        @"BXPACCFlag": dataModel.bxpAccContent,
        @"BXPTHFlag": dataModel.bxpTHContent,
        @"BXPButtonFlag": dataModel.bxpBtnContent,
        @"BXPTagFlag": dataModel.bxpTSContent,
        @"OtherTypeFlag": dataModel.otherContent,
        @"BXPPirFlag": dataModel.bxpPirContent,
        @"BXPTofFlag": dataModel.bxpTofContent
    };
    // 2. 生成纯参数TXT内容
    NSString *configContent = [self generateFullJSTXTWithParameters:parameters];
    NSString *txtFilePath = [self saveConfigTXT:configContent];
    [[MKHudManager share] hide];
    [self sendConfigFileByEmail:txtFilePath];
}

#pragma mark - 参数提取与替换
- (NSString *)generateFullJSTXTWithParameters:(NSDictionary *)parameters {
    // 1. 读取原始JS文件全部内容
    NSString *jsPath = [self loadJsPath];
    if (!ValidStr(jsPath)) {
        NSLog(@"[MKAFDeviceInfoController] loadJsPath returned nil, bundle not found");
        return @"";
    }

    // 2. 读取原始JS内容
    NSMutableString *jsContent = [NSMutableString stringWithContentsOfFile:jsPath
                                                                encoding:NSUTF8StringEncoding
                                                                   error:nil];
    if (!jsContent) {
        NSLog(@"[MKAFDeviceInfoController] Failed to read JS file at: %@", jsPath);
        return @"";
    }

    // 3. 定义参数替换字典（包含所有可能的参数格式）
    NSDictionary *paramReplacements = @{
        @"iBeaconFlag": @"(0x01FF|\\d+)",
        @"EddystoneUIDFlag": @"(0xFF|\\d+)",
        @"EddystoneURLFlag": @"(0x7F|\\d+)",
        @"EddystoneTLMFlag": @"(0x03FF|\\d+)",
        @"BXPiBeaconFlag": @"(0x07FF|\\d+)",
        @"BXPDeviceInfoFlag": @"(0x1FFF|\\d+)",
        @"BXPACCFlag": @"(0x1FFF|\\d+)",
        @"BXPTHFlag": @"(0x07FF|\\d+)",
        @"BXPButtonFlag": @"(0x03FFFF|\\d+)",
        @"BXPTagFlag": @"(0x0FFF|\\d+)",
        @"OtherTypeFlag": @"(0x1F|\\d+)",
        @"BXPPirFlag": @"(0x3FFF|\\d+)",
        @"BXPTofFlag": @"(0x0FFF|\\d+)"
    };

    // 4. 执行精准替换（保留原始格式）
    for (NSString *paramName in parameters.allKeys) {
        NSString *pattern = [NSString stringWithFormat:@"var %@ = %@;",
                           paramName,
                           paramReplacements[paramName]];

        NSString *replacement = [NSString stringWithFormat:@"var %@ = %@;",
                                paramName,
                                parameters[paramName]];

        NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:pattern
                                                                             options:0
                                                                               error:nil];
        [regex replaceMatchesInString:jsContent
                              options:0
                                range:NSMakeRange(0, jsContent.length)
                         withTemplate:replacement];
    }

    // 5. 添加生成标记
    [jsContent insertString:[NSString stringWithFormat:@"// Config generated on %@\n", [NSDate date]]
                    atIndex:0];

    return jsContent;
}

#pragma mark - 文件操作
- (NSString *)saveConfigTXT:(NSString *)content {
    NSString *fileName = @"LW003-B-PRO decoder.txt";
    NSString *filePath = [[NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,NSUserDomainMask,YES)lastObject] stringByAppendingPathComponent:fileName];

    [content writeToFile:filePath
              atomically:YES
                encoding:NSUTF8StringEncoding
                   error:nil];

    return filePath;
}

#pragma mark - 邮件发送
- (void)sendConfigFileByEmail:(NSString *)filePath {
    if (![MFMailComposeViewController canSendMail]) {
        //如果是未绑定有效的邮箱，则跳转到系统自带的邮箱去处理
        [[UIApplication sharedApplication]openURL:[NSURL URLWithString:@"MESSAGE://"]
                                          options:@{}
                                completionHandler:nil];
        return;
    }

    MFMailComposeViewController *mailer = [MFMailComposeViewController new];
    mailer.mailComposeDelegate = self;
    [mailer setSubject:@"LW003-B-PRO-decoder"];
    [mailer setMessageBody:@"LW003-B-PRO decoder" isHTML:NO];
    [mailer addAttachmentData:[NSData dataWithContentsOfFile:filePath]
                     mimeType:@"text/plain"
                     fileName:[filePath lastPathComponent]];

    [self presentViewController:mailer animated:YES completion:nil];
}

- (NSString *)loadJsPath {
    NSString *jsName = @"LW003_B_PRO";
    NSString *jsExt = @"js";

    // SPM 自动生成资源 bundle 的命名格式为 <Target>_<Module>.bundle，
    // 例如 MKLoRaWAN-AF_MKLoRaWAN-AF.bundle；旧工程可能是 MKLoRaWAN-AF.bundle。
    NSArray<NSString *> *bundleNames = @[
        @"MKLoRaWAN-AF_MKLoRaWAN-AF",
        @"MKLoRaWAN-AF",
    ];
    NSArray<NSBundle *> *candidates = @[
        [NSBundle mainBundle],
        [NSBundle bundleForClass:[self class]],
        [NSBundle bundleForClass:NSClassFromString(@"MKAFDeviceInfoController")],
    ];
    for (NSBundle *bundle in candidates) {
        if (!bundle) continue;
        // 1. 尝试直接在该 bundle 里找 JS
        NSString *direct = [bundle pathForResource:jsName ofType:jsExt];
        if (ValidStr(direct)) return direct;
        // 2. 尝试在该 bundle 里找各命名的 .bundle 再取 JS
        for (NSString *bn in bundleNames) {
            NSString *bundlePath = [bundle pathForResource:bn ofType:@"bundle"];
            if (!ValidStr(bundlePath)) continue;
            NSString *jsPath = [[NSBundle bundleWithPath:bundlePath] pathForResource:jsName ofType:jsExt];
            if (ValidStr(jsPath)) return jsPath;
        }
    }
    NSLog(@"[MKAFDeviceInfoController] %@.%@ not found in any candidate bundle", jsName, jsExt);
    return nil;
}

@end
