//
//  MKAFTimingReportSettingCell.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAFTimingReportSettingCellModel : NSObject

/// 当前cell所处功能号
@property (nonatomic, assign)NSInteger type;

/// 当前cell在type中的index
@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, assign)NSInteger hourIndex;

@property (nonatomic, assign)NSInteger timeSpaceIndex;

@end

@protocol MKAFTimingReportSettingCellDelegate <NSObject>

/// 删除操作
/// @param type type
/// @param index index
- (void)af_timingReportSettingCell_cellDeleteButtonPressed:(NSInteger)type index:(NSInteger)index;

/// 用户选择了hour事件
- (void)af_timingReportSettingCell_hourButtonPressed:(NSInteger)type index:(NSInteger)index;

/// 用户选择了时间间隔事件
- (void)af_timingReportSettingCell_timeSpaceButtonPressed:(NSInteger)type index:(NSInteger)index;

/**
 重新设置cell的子控件位置，主要是删除按钮方面的处理
 */
- (void)af_timingReportSettingCell_cellResetFrame;

/// cell的点击事件，用来重置cell的布局
- (void)af_timingReportSettingCell_cellTapAction;

@end

@interface MKAFTimingReportSettingCell : MKBaseCell

@property (nonatomic, weak)id <MKAFTimingReportSettingCellDelegate>delegate;

@property (nonatomic, strong)MKAFTimingReportSettingCellModel *dataModel;

+ (MKAFTimingReportSettingCell *)initCellWithTableView:(UITableView *)tableView;

- (BOOL)canReset;
- (void)resetCellFrame;
- (void)resetFlagForFrame;

@end

NS_ASSUME_NONNULL_END
