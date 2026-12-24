// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_ai_security_get_ai_security_args_doc}
/// Arguments for getAiSecurity.
/// {@endtemplate}
/// {@macro pulumi_index_get_ai_security_get_ai_security_args_doc}
class const GetAiSecurityArgs({
  /// Defines the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString));
  }
}
