// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_data_quality_spec_post_scan_actions_bigquery_export.dart';
import 'datascan_data_quality_spec_post_scan_actions_notification_report.dart';

class const DatascanDataQualitySpecPostScanActions({
  /// If set, results will be exported to the provided BigQuery table.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecPostScanActionsBigqueryExport?>?
  bigqueryExport,

  /// The configuration of notification report post scan action.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecPostScanActionsNotificationReport?>?
  notificationReport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryExport':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecPostScanActionsBigqueryExport,
            Map<String, dynamic>
          >(bigqueryExport, (value) => value.toMap()),
      'notificationReport':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecPostScanActionsNotificationReport,
            Map<String, dynamic>
          >(notificationReport, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryExport: pulumi.decodeOptionalObjectInput(
        map['bigqueryExport'],
        DatascanDataQualitySpecPostScanActionsBigqueryExport.fromMap,
      ),
      notificationReport: pulumi.decodeOptionalObjectInput(
        map['notificationReport'],
        DatascanDataQualitySpecPostScanActionsNotificationReport.fromMap,
      ),
    );
  }
}
