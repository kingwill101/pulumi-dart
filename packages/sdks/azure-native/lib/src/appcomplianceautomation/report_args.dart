// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_metadata.dart';
import 'storage_info.dart';

/// {@template pulumi_appcomplianceautomation_report_args_doc}
/// The set of arguments for Report.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_report_args_doc}
class const ReportArgs({
  /// A list of comma-separated offerGuids indicates a series of offerGuids that map to the report. For example, "00000000-0000-0000-0000-000000000001,00000000-0000-0000-0000-000000000002" and "00000000-0000-0000-0000-000000000003".
  final pulumi.Input<String?>? offerGuid,

  /// Report Name.
  final pulumi.Input<String?>? reportName,

  /// List of resource data.
  required final pulumi.Input<List<ResourceMetadata>> resources,

  /// The information of 'bring your own storage' binding to the report
  final pulumi.Input<StorageInfo?>? storageInfo,

  /// Report collection trigger time's time zone, the available list can be obtained by executing "Get-TimeZone -ListAvailable" in PowerShell.
  /// An example of valid timezone id is "Pacific Standard Time".
  required final pulumi.Input<String> timeZone,

  /// Report collection trigger time.
  required final pulumi.Input<String> triggerTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offerGuid': ?offerGuid,
      'reportName': ?reportName,
      'resources':
          pulumi.Input.mapInputValue<
            List<ResourceMetadata>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<ResourceMetadata, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'storageInfo':
          ?pulumi.Input.mapOptionalInputValue<
            StorageInfo,
            Map<String, dynamic>
          >(storageInfo, (value) => value.toMap()),
      'timeZone': timeZone,
      'triggerTime': triggerTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offerGuid: pulumi.decodeOptionalInput(
        map['offerGuid'],
        pulumi.decodeString,
      ),
      reportName: pulumi.decodeOptionalInput(
        map['reportName'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, ResourceMetadata.fromMap),
      ),
      storageInfo: pulumi.decodeOptionalObjectInput(
        map['storageInfo'],
        StorageInfo.fromMap,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      triggerTime: pulumi.decodeInput(map['triggerTime'], pulumi.decodeString),
    );
  }
}
