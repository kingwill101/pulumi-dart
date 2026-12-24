// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_custom_hostname_fallback_origin_custom_hostname_fallback_origin_args_doc}
/// The set of arguments for CustomHostnameFallbackOrigin.
/// {@endtemplate}
/// {@macro pulumi_index_custom_hostname_fallback_origin_custom_hostname_fallback_origin_args_doc}
class const CustomHostnameFallbackOriginArgs({
  /// Your origin hostname that requests to your custom hostnames will be sent to.
  required final pulumi.Input<String> origin,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'origin': origin, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      origin: pulumi.decodeInput(map['origin'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
