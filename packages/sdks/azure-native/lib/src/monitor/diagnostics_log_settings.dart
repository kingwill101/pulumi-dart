// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microsoft_common_retention_policy.dart';

/// Part of MultiTenantDiagnosticSettings. Specifies the settings for a particular log.
class const DiagnosticsLogSettings({
  /// Name of a Diagnostic Log category for a resource type this setting is applied to. To obtain the list of Diagnostic Log categories for a resource, first perform a GET diagnostic settings operation.
  final pulumi.Input<String?>? category,

  /// Name of a Diagnostic Log category group for a resource type this setting is applied to. To obtain the list of Diagnostic Log categories for a resource, first perform a GET diagnostic settings operation.
  final pulumi.Input<String?>? categoryGroup,

  /// a value indicating whether this log is enabled.
  required final pulumi.Input<bool> enabled,

  /// the retention policy for this log.
  final pulumi.Input<MicrosoftCommonRetentionPolicy?>? retentionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'categoryGroup': ?categoryGroup,
      'enabled': enabled,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            MicrosoftCommonRetentionPolicy,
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
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        MicrosoftCommonRetentionPolicy.fromMap,
      ),
    );
  }
}
