// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_audit_log_export_configuration_args_doc}
/// The set of arguments for AuditLogExportConfiguration.
/// {@endtemplate}
/// {@macro pulumi_api_audit_log_export_configuration_args_doc}
class const AuditLogExportConfigurationArgs({
  /// Whether the audit log export is enabled.
  required final pulumi.Input<bool> newEnabled,

  /// The new S3-compatible configuration for audit log export. Mutually exclusive with newS3Configuration.
  final pulumi.Input<dynamic>? newS3CompatibleConfiguration,

  /// The new S3 configuration for audit log export.
  required final pulumi.Input<dynamic> newS3Configuration,

  /// The organization name
  required final pulumi.Input<String> orgName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newEnabled': newEnabled,
      'newS3CompatibleConfiguration': ?newS3CompatibleConfiguration,
      'newS3Configuration': newS3Configuration,
      'orgName': orgName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newEnabled: pulumi.decodeInput(map['newEnabled'], pulumi.decodeBool),
      newS3CompatibleConfiguration: pulumi.decodeOptionalInput(
        map['newS3CompatibleConfiguration'],
        (value) => value,
      ),
      newS3Configuration: pulumi.decodeInput(
        map['newS3Configuration'],
        (value) => value,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
    );
  }
}
