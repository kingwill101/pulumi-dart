// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_origin_tls_compliance_modes_get_origin_tls_compliance_modes_args_doc}
/// Arguments for getOriginTlsComplianceModes.
/// {@endtemplate}
/// {@macro pulumi_index_get_origin_tls_compliance_modes_get_origin_tls_compliance_modes_args_doc}
class const GetOriginTlsComplianceModesArgs({
  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString));
  }
}
