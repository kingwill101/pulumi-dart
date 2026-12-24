// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_dashboard_publish_options_ad_hoc_filtering_option.dart';
import 'dashboard_dashboard_publish_options_data_point_drill_up_down_option.dart';
import 'dashboard_dashboard_publish_options_data_point_menu_label_option.dart';
import 'dashboard_dashboard_publish_options_data_point_tooltip_option.dart';
import 'dashboard_dashboard_publish_options_export_to_csv_option.dart';
import 'dashboard_dashboard_publish_options_export_with_hidden_fields_option.dart';
import 'dashboard_dashboard_publish_options_sheet_controls_option.dart';
import 'dashboard_dashboard_publish_options_sheet_layout_element_maximization_option.dart';
import 'dashboard_dashboard_publish_options_visual_axis_sort_option.dart';
import 'dashboard_dashboard_publish_options_visual_menu_option.dart';

class const DashboardDashboardPublishOptions({
  /// Ad hoc (one-time) filtering option. See `adHocFilteringOption`.
  final pulumi.Input<DashboardDashboardPublishOptionsAdHocFilteringOption?>?
  adHocFilteringOption,

  /// Drill-down options of data points in a dashboard. See `dataPointDrillUpDownOption`.
  final pulumi.Input<
    DashboardDashboardPublishOptionsDataPointDrillUpDownOption?
  >?
  dataPointDrillUpDownOption,

  /// Data point menu label options of a dashboard. See `dataPointMenuLabelOption`.
  final pulumi.Input<DashboardDashboardPublishOptionsDataPointMenuLabelOption?>?
  dataPointMenuLabelOption,

  /// Data point tool tip options of a dashboard. See `dataPointTooltipOption`.
  final pulumi.Input<DashboardDashboardPublishOptionsDataPointTooltipOption?>?
  dataPointTooltipOption,

  /// Export to `.csv` option. See `exportToCsvOption`.
  final pulumi.Input<DashboardDashboardPublishOptionsExportToCsvOption?>?
  exportToCsvOption,

  /// Whether hidden fields are exported with a dashboard. See `exportWithHiddenFieldsOption`.
  final pulumi.Input<
    DashboardDashboardPublishOptionsExportWithHiddenFieldsOption?
  >?
  exportWithHiddenFieldsOption,

  /// Sheet controls option. See `sheetControlsOption`.
  final pulumi.Input<DashboardDashboardPublishOptionsSheetControlsOption?>?
  sheetControlsOption,

  /// Sheet layout maximization options of a dashboard. See `sheetLayoutElementMaximizationOption`.
  final pulumi.Input<
    DashboardDashboardPublishOptionsSheetLayoutElementMaximizationOption?
  >?
  sheetLayoutElementMaximizationOption,

  /// Axis sort options of a dashboard. See `visualAxisSortOption`.
  final pulumi.Input<DashboardDashboardPublishOptionsVisualAxisSortOption?>?
  visualAxisSortOption,

  /// Menu options of a visual in a dashboard. See `visualMenuOption`.
  final pulumi.Input<DashboardDashboardPublishOptionsVisualMenuOption?>?
  visualMenuOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adHocFilteringOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsAdHocFilteringOption,
            Map<String, dynamic>
          >(adHocFilteringOption, (value) => value.toMap()),
      'dataPointDrillUpDownOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsDataPointDrillUpDownOption,
            Map<String, dynamic>
          >(dataPointDrillUpDownOption, (value) => value.toMap()),
      'dataPointMenuLabelOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsDataPointMenuLabelOption,
            Map<String, dynamic>
          >(dataPointMenuLabelOption, (value) => value.toMap()),
      'dataPointTooltipOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsDataPointTooltipOption,
            Map<String, dynamic>
          >(dataPointTooltipOption, (value) => value.toMap()),
      'exportToCsvOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsExportToCsvOption,
            Map<String, dynamic>
          >(exportToCsvOption, (value) => value.toMap()),
      'exportWithHiddenFieldsOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsExportWithHiddenFieldsOption,
            Map<String, dynamic>
          >(exportWithHiddenFieldsOption, (value) => value.toMap()),
      'sheetControlsOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsSheetControlsOption,
            Map<String, dynamic>
          >(sheetControlsOption, (value) => value.toMap()),
      'sheetLayoutElementMaximizationOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsSheetLayoutElementMaximizationOption,
            Map<String, dynamic>
          >(sheetLayoutElementMaximizationOption, (value) => value.toMap()),
      'visualAxisSortOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsVisualAxisSortOption,
            Map<String, dynamic>
          >(visualAxisSortOption, (value) => value.toMap()),
      'visualMenuOption':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptionsVisualMenuOption,
            Map<String, dynamic>
          >(visualMenuOption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adHocFilteringOption: pulumi.decodeOptionalObjectInput(
        map['adHocFilteringOption'],
        DashboardDashboardPublishOptionsAdHocFilteringOption.fromMap,
      ),
      dataPointDrillUpDownOption: pulumi.decodeOptionalObjectInput(
        map['dataPointDrillUpDownOption'],
        DashboardDashboardPublishOptionsDataPointDrillUpDownOption.fromMap,
      ),
      dataPointMenuLabelOption: pulumi.decodeOptionalObjectInput(
        map['dataPointMenuLabelOption'],
        DashboardDashboardPublishOptionsDataPointMenuLabelOption.fromMap,
      ),
      dataPointTooltipOption: pulumi.decodeOptionalObjectInput(
        map['dataPointTooltipOption'],
        DashboardDashboardPublishOptionsDataPointTooltipOption.fromMap,
      ),
      exportToCsvOption: pulumi.decodeOptionalObjectInput(
        map['exportToCsvOption'],
        DashboardDashboardPublishOptionsExportToCsvOption.fromMap,
      ),
      exportWithHiddenFieldsOption: pulumi.decodeOptionalObjectInput(
        map['exportWithHiddenFieldsOption'],
        DashboardDashboardPublishOptionsExportWithHiddenFieldsOption.fromMap,
      ),
      sheetControlsOption: pulumi.decodeOptionalObjectInput(
        map['sheetControlsOption'],
        DashboardDashboardPublishOptionsSheetControlsOption.fromMap,
      ),
      sheetLayoutElementMaximizationOption: pulumi.decodeOptionalObjectInput(
        map['sheetLayoutElementMaximizationOption'],
        DashboardDashboardPublishOptionsSheetLayoutElementMaximizationOption
            .fromMap,
      ),
      visualAxisSortOption: pulumi.decodeOptionalObjectInput(
        map['visualAxisSortOption'],
        DashboardDashboardPublishOptionsVisualAxisSortOption.fromMap,
      ),
      visualMenuOption: pulumi.decodeOptionalObjectInput(
        map['visualMenuOption'],
        DashboardDashboardPublishOptionsVisualMenuOption.fromMap,
      ),
    );
  }
}
