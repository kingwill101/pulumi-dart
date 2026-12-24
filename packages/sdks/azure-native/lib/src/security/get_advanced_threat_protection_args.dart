// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_advanced_threat_protection_args_doc}
/// Arguments for getAdvancedThreatProtection.
/// {@endtemplate}
/// {@macro pulumi_security_get_advanced_threat_protection_args_doc}
class const GetAdvancedThreatProtectionArgs({
  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceId,

  /// Advanced Threat Protection setting name.
  required final pulumi.Input<String> settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceId': resourceId,
      'settingName': settingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      settingName: pulumi.decodeInput(map['settingName'], pulumi.decodeString),
    );
  }
}
