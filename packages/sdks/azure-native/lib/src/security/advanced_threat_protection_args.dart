// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_advanced_threat_protection_args_doc}
/// The set of arguments for AdvancedThreatProtection.
/// {@endtemplate}
/// {@macro pulumi_security_advanced_threat_protection_args_doc}
class const AdvancedThreatProtectionArgs({
  /// Indicates whether Advanced Threat Protection is enabled.
  final pulumi.Input<bool?>? isEnabled,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceId,

  /// Advanced Threat Protection setting name.
  final pulumi.Input<String?>? settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isEnabled': ?isEnabled,
      'resourceId': resourceId,
      'settingName': ?settingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      settingName: pulumi.decodeOptionalInput(
        map['settingName'],
        pulumi.decodeString,
      ),
    );
  }
}
