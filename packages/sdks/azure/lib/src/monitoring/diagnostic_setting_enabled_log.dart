// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_setting_enabled_log_retention_policy.dart';

class const DiagnosticSettingEnabledLog({
  /// The name of a Diagnostic Log Category for this Resource.
  ///
  /// &gt; **NOTE:** The Log Categories available vary depending on the Resource being used. You may wish to use the `azure.monitoring.getDiagnosticCategories` Data Source or [list of service specific schemas](https://docs.microsoft.com/azure/azure-monitor/platform/resource-logs-schema#service-specific-schemas) to identify which categories are available for a given Resource.
  final pulumi.Input<String?>? category,

  /// The name of a Diagnostic Log Category Group for this Resource.
  ///
  /// &gt; **NOTE:** Not all resources have category groups available.
  ///
  /// &gt; **NOTE:** Exactly one of `category` or `categoryGroup` must be specified.
  final pulumi.Input<String?>? categoryGroup,
  final pulumi.Input<DiagnosticSettingEnabledLogRetentionPolicy?>?
  retentionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'categoryGroup': ?categoryGroup,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticSettingEnabledLogRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      categoryGroup: pulumi.decodeOptionalInput(
        map['categoryGroup'],
        pulumi.decodeString,
      ),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        DiagnosticSettingEnabledLogRetentionPolicy.fromMap,
      ),
    );
  }
}
