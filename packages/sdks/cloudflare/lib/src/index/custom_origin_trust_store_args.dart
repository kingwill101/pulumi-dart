// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_custom_origin_trust_store_custom_origin_trust_store_args_doc}
/// The set of arguments for CustomOriginTrustStore.
/// {@endtemplate}
/// {@macro pulumi_index_custom_origin_trust_store_custom_origin_trust_store_args_doc}
class const CustomOriginTrustStoreArgs({
  /// The root CA certificate in PEM format. Only root CA certificates are accepted; intermediate and leaf certificates are not supported.
  required final pulumi.Input<String> certificate,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificate': certificate, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
