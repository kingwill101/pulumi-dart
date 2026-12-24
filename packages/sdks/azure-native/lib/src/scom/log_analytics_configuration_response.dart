// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for Log Analytics linking to SCOM managed instance.
class LogAnalyticsConfigurationResponse {
  /// The types of data to be ingested to Log Analytics workspace.
  final pulumi.Input<List<String>?>? dataTypes;

  /// A one-time optional parameter to import data of last 7 days.
  final pulumi.Input<bool?>? importData;

  /// The resource ID of the Log Analytics workspace to be used.
  final pulumi.Input<String?>? workspaceId;

  /// Creates a new [LogAnalyticsConfigurationResponse].
  /// [dataTypes] The types of data to be ingested to Log Analytics workspace.
  /// [importData] A one-time optional parameter to import data of last 7 days.
  /// [workspaceId] The resource ID of the Log Analytics workspace to be used.
  new({this.dataTypes, pulumi.Input<bool?>? importData, this.workspaceId})
    : importData = importData ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTypes': ?dataTypes,
      'importData': ?importData,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataTypes: pulumi.decodeOptionalInput(
        map['dataTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      importData: pulumi.decodeOptionalInput(
        map['importData'],
        pulumi.decodeBool,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
