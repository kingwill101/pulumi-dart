// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aad_diagnostic_setting_enabled_log_retention_policy.dart';

class const AadDiagnosticSettingEnabledLog({
  /// The log category for the Azure Active Directory Diagnostic.
  required final pulumi.Input<String> category,
  final pulumi.Input<AadDiagnosticSettingEnabledLogRetentionPolicy?>?
  retentionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AadDiagnosticSettingEnabledLogRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        AadDiagnosticSettingEnabledLogRetentionPolicy.fromMap,
      ),
    );
  }
}
