//
//  MKAFGeneralController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/19.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFGeneralController.h"

#import "Masonry.h"

#import "MLInputDodger.h"

#import "MKMacroDefines.h"
#import "MKBaseTableView.h"
#import "UIView+MKAdd.h"

#import "MKHudManager.h"
#import "MKSettingTextCell.h"
#import "MKTextSwitchCell.h"
#import "MKTextFieldCell.h"
#import "MKTableSectionLineHeader.h"

#import "MKAFGeneralSettingsModel.h"

#import "MKAFConnectModel.h"

#import "MKLoRaBleSettingsController.h"
#import "MKAFBleSettingsModel.h"
#import "MKLoRaTHSettingsController.h"
#import "MKAFTHSettingsModel.h"
#import "MKAFOnOffSettingsController.h"
#import "MKLoRaGpsFixSettingsController.h"
#import "MKAFGpsFixSettingsModel.h"

#import "MKLoRaAxisSettingController.h"

#import "MKAFAxisSettingModel.h"

@interface MKAFGeneralController ()<UITableViewDelegate,
UITableViewDataSource,
MKTextFieldCellDelegate,
mk_textSwitchCellDelegate>

@property (nonatomic, strong)MKBaseTableView *tableView;

@property (nonatomic, strong)NSMutableArray *section0List;

@property (nonatomic, strong)NSMutableArray *section1List;

@property (nonatomic, strong)NSMutableArray *section2List;

@property (nonatomic, strong)NSMutableArray *section3List;

@property (nonatomic, strong)NSMutableArray *section4List;

@property (nonatomic, strong)NSMutableArray *section5List;

@property (nonatomic, strong)NSMutableArray *headerList;

@property (nonatomic, strong)MKAFGeneralSettingsModel *dataModel;

@end

@implementation MKAFGeneralController

- (void)dealloc {
    NSLog(@"MKAFGeneralController销毁");
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    self.view.shiftHeightAsDodgeViewForMLInputDodger = 50.0f;
    [self.view registerAsDodgeViewForMLInputDodgerWithOriginalY:self.view.frame.origin.y];
    [self readDataFromDevice];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadSubViews];
    [self loadSectionDatas];
}

#pragma mark - super method
- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_af_popToRootViewControllerNotification" object:nil];
}

- (void)rightButtonMethod {
    [self saveDataToDevice];
}

#pragma mark - section mapping
- (NSInteger)actualSectionForDisplaySection:(NSInteger)section {
    if ([MKAFConnectModel shared].isV103Later) {
        return section;
    }
    // V1.0.3: 0→Bluetooth(1), 1→T&H(2), 2→Heartbeat(4), 3→Transfer(5)
    switch (section) {
        case 0: return 1;
        case 1: return 2;
        case 2: return 4;
        case 3: return 5;
        default: return -1;
    }
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSInteger actualSection = [self actualSectionForDisplaySection:indexPath.section];
    if (actualSection == 5) {
        MKTextSwitchCellModel *cellModel = self.section5List[indexPath.row];
        return [cellModel cellHeightWithContentWidth:kViewWidth];
    }
    return 44.f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 10.f;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    MKTableSectionLineHeader *header = [MKTableSectionLineHeader initHeaderViewWithTableView:tableView];
    header.headerModel = self.headerList[section];
    return header;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSInteger actualSection = [self actualSectionForDisplaySection:indexPath.section];
    if (actualSection == 0 && indexPath.row == 0) {
        //GPS Fix Function Settings
        MKLoRaGpsFixSettingsController *vc = [[MKLoRaGpsFixSettingsController alloc] init];
        vc.protocol = [[MKAFGpsFixSettingsModel alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (actualSection == 1 && indexPath.row == 0) {
        //Bluetooth Broadcast Settings
        MKLoRaBleSettingsController *vc = [[MKLoRaBleSettingsController alloc] init];
        MKAFBleSettingsModel *model = [[MKAFBleSettingsModel alloc] init];
        model.settingsController = vc;
        vc.protocol = model;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (actualSection == 2 && indexPath.row == 0) {
        //T&H Settings
        MKLoRaTHSettingsController *vc = [[MKLoRaTHSettingsController alloc] init];
        vc.protocol = [[MKAFTHSettingsModel alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (actualSection == 3 && indexPath.row == 0) {
        //3-Axis Setting
        MKLoRaAxisSettingController *vc = [[MKLoRaAxisSettingController alloc] init];
        vc.protocol = [[MKAFAxisSettingModel alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
}

#pragma mark - UITableViewDataSource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return [MKAFConnectModel shared].isV103Later ? 6 : 4;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger actualSection = [self actualSectionForDisplaySection:section];
    if (actualSection == 0) {
        return self.section0List.count;
    }
    if (actualSection == 1) {
        return self.section1List.count;
    }
    if (actualSection == 2) {
        return self.section2List.count;
    }
    if (actualSection == 3) {
        return self.section3List.count;
    }
    if (actualSection == 4) {
        return self.section4List.count;
    }
    if (actualSection == 5) {
        return self.section5List.count;
    }
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSInteger actualSection = [self actualSectionForDisplaySection:indexPath.section];
    if (actualSection == 0) {
        MKSettingTextCell *cell = [MKSettingTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section0List[indexPath.row];
        return cell;
    }
    if (actualSection == 1) {
        MKSettingTextCell *cell = [MKSettingTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section1List[indexPath.row];
        return cell;
    }
    if (actualSection == 2) {
        MKSettingTextCell *cell = [MKSettingTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section2List[indexPath.row];
        return cell;
    }
    if (actualSection == 3) {
        MKSettingTextCell *cell = [MKSettingTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section3List[indexPath.row];
        return cell;
    }
    if (actualSection == 4) {
        MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
        cell.dataModel = self.section4List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    MKTextSwitchCell *cell = [MKTextSwitchCell initCellWithTableView:tableView];
    cell.dataModel = self.section5List[indexPath.row];
    cell.delegate = self;
    return cell;
}

#pragma mark - MKTextFieldCellDelegate
/// textField内容发送改变时的回调事件
/// @param index 当前cell所在的index
/// @param value 当前textField的值
- (void)mk_deviceTextCellValueChanged:(NSInteger)index textValue:(NSString *)value {
    if (index == 0) {
        //Heartbeat Interval
        self.dataModel.interval = value;
        MKTextFieldCellModel *cellModel = self.section4List[0];
        cellModel.textFieldValue = value;
        return;
    }
}

#pragma mark - mk_textSwitchCellDelegate
/// 开关状态发生改变了
/// @param isOn 当前开关状态
/// @param index 当前cell所在的index
- (void)mk_textSwitchCellStatusChanged:(BOOL)isOn index:(NSInteger)index {
    if (index == 0) {
        //Continuity Transfer Function
        self.dataModel.transfer = isOn;
        MKTextSwitchCellModel *cellModel = self.section5List[0];
        cellModel.isOn = isOn;
        return;
    }
}

#pragma mark - interface
- (void)readDataFromDevice {
    [[MKHudManager share] showHUDWithTitle:@"Reading..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel readDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        MKTextFieldCellModel *cellModel1 = self.section4List[0];
        cellModel1.textFieldValue = self.dataModel.interval;
        
        MKTextSwitchCellModel *cellModel2 = self.section5List[0];
        cellModel2.isOn = self.dataModel.transfer;
        
        [self.tableView reloadData];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

- (void)saveDataToDevice {
    [[MKHudManager share] showHUDWithTitle:@"Config..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel configDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:@"Success"];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        MKTextSwitchCellModel *cellModel = self.section5List[0];
        cellModel.isOn = !self.dataModel.transfer;
        self.dataModel.transfer = !self.dataModel.transfer;
        [self.tableView reloadData];
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

#pragma mark - loadSections
- (void)loadSectionDatas {
    if ([MKAFConnectModel shared].isV103Later) {
        [self loadSection0Datas];
    }
    [self loadSection1Datas];
    [self loadSection2Datas];
    if ([MKAFConnectModel shared].isV103Later) {
        [self loadSection3Datas];
    }
    [self loadSection4Datas];
    [self loadSection5Datas];

    NSInteger sectionCount = [MKAFConnectModel shared].isV103Later ? 6 : 4;
    for (NSInteger i = 0; i < sectionCount; i ++) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        [self.headerList addObject:headerModel];
    }

    [self.tableView reloadData];
}

- (void)loadSection0Datas {
    MKSettingTextCellModel *cellModel = [[MKSettingTextCellModel alloc] init];
    cellModel.leftMsg = @"GPS Fix Function Settings";
    [self.section0List addObject:cellModel];
}

- (void)loadSection1Datas {
    MKSettingTextCellModel *cellModel = [[MKSettingTextCellModel alloc] init];
    cellModel.leftMsg = @"Bluetooth Broadcast Settings";
    [self.section1List addObject:cellModel];
}

- (void)loadSection2Datas {
    MKSettingTextCellModel *cellModel = [[MKSettingTextCellModel alloc] init];
    cellModel.leftMsg = @"T&H Settings";
    [self.section2List addObject:cellModel];
}

- (void)loadSection3Datas {
    MKSettingTextCellModel *cellModel = [[MKSettingTextCellModel alloc] init];
    cellModel.leftMsg = @"3-Axis Setting";
    [self.section3List addObject:cellModel];
}

- (void)loadSection4Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Heartbeat Interval";
    cellModel.msgFont = MKFont(13.f);
    cellModel.textPlaceholder = @"1 ~ 14400";
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.maxLength = 5;
    cellModel.unit = @"Mins";
    [self.section4List addObject:cellModel];
}

- (void)loadSection5Datas {
    MKTextSwitchCellModel *cellModel = [[MKTextSwitchCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Continuity Transfer Function";
    cellModel.msgFont = MKFont(13.f);
    cellModel.noteMsg = @"*When the device encounters network disconnection or power failure, whether continue to transfer the data that hadn't been uploaded before when it is connected to the network or powered up again";
    cellModel.noteMsgColor = RGBCOLOR(102, 102, 102);
    [self.section5List addObject:cellModel];
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = @"General Settings";
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-AF", @"MKAFBleGatewayController", @"af_slotSaveIcon@2x.png") forState:UIControlStateNormal];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.right.mas_equalTo(0);
        make.top.equalTo(self.view).offset(kTopBarHeight);
        make.bottom.equalTo(self.view).offset(-(kSafeAreaHeight + 49));
    }];
}

#pragma mark - getter
- (MKBaseTableView *)tableView {
    if (!_tableView) {
        _tableView = [[MKBaseTableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.backgroundColor = RGBCOLOR(242, 242, 242);
        _tableView.delegate = self;
        _tableView.dataSource = self;
    }
    return _tableView;
}

- (NSMutableArray *)section0List {
    if (!_section0List) {
        _section0List = [NSMutableArray array];
    }
    return _section0List;
}

- (NSMutableArray *)section1List {
    if (!_section1List) {
        _section1List = [NSMutableArray array];
    }
    return _section1List;
}

- (NSMutableArray *)section2List {
    if (!_section2List) {
        _section2List = [NSMutableArray array];
    }
    return _section2List;
}

- (NSMutableArray *)section3List {
    if (!_section3List) {
        _section3List = [NSMutableArray array];
    }
    return _section3List;
}

- (NSMutableArray *)section4List {
    if (!_section4List) {
        _section4List = [NSMutableArray array];
    }
    return _section4List;
}

- (NSMutableArray *)section5List {
    if (!_section5List) {
        _section5List = [NSMutableArray array];
    }
    return _section5List;
}

- (NSMutableArray *)headerList {
    if (!_headerList) {
        _headerList = [NSMutableArray array];
    }
    return _headerList;
}

- (MKAFGeneralSettingsModel *)dataModel {
    if (!_dataModel) {
        _dataModel = [[MKAFGeneralSettingsModel alloc] init];
    }
    return _dataModel;
}

@end
