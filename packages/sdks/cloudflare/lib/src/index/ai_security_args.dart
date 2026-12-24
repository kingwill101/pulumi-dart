// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_ai_security_ai_security_args_doc}
/// The set of arguments for AiSecurity.
/// {@endtemplate}
/// {@macro pulumi_index_ai_security_ai_security_args_doc}
class const AiSecurityArgs({
  /// Whether AI Security for Apps is enabled on the zone.
  final pulumi.Input<bool?>? enabled,

  /// Defines the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
