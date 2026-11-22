//
//  MKAFGpsFixSettingsController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKAFGpsFixSettingsController.h"

#import "MKMacroDefines.h"

#import "MKAFGpsFixSettingsModel.h"

#import "MKAFPeriodicReportSettingModel.h"
#import "MKAFTimingReportSettingModel.h"
#import "MKAFMotionReportSettingController.h"

#import "MKLoRaPeriodicReportSettingController.h"
#import "MKLoRaTimingReportSettingController.h"

@interface MKLoRaGpsFixSettingsController (MKSuperCall)
- (void)loadSubViews;
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKAFGpsFixSettingsController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAFGpsFixSettingsModel alloc] init];
    }
    return self;
}

#pragma mark - super method

- (void)loadSubViews {
    [super loadSubViews];
    [self setNavTitleFont:MKFont(13.f)];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-AF", @"MKAFGpsFixSettingsController", @"af_slotSaveIcon@2x.png") forState:UIControlStateNormal];
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 2 && indexPath.row == 0) {
        //Periodic Report Settings
        MKLoRaPeriodicReportSettingController *vc = [[MKLoRaPeriodicReportSettingController alloc] init];
        vc.protocol = [[MKAFPeriodicReportSettingModel alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 2 && indexPath.row == 1) {
        //Timing Report Settings
        MKLoRaTimingReportSettingController *vc = [[MKLoRaTimingReportSettingController alloc] init];
        vc.protocol = [[MKAFTimingReportSettingModel alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 2 && indexPath.row == 2) {
        //Motion Report Settings
        MKAFMotionReportSettingController *vc = [[MKAFMotionReportSettingController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

@end
