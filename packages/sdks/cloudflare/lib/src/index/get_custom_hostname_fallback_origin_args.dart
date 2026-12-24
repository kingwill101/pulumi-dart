// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_custom_hostname_fallback_origin_get_custom_hostname_fallback_origin_args_doc}
/// Arguments for getCustomHostnameFallbackOrigin.
/// {@endtemplate}
/// {@macro pulumi_index_get_custom_hostname_fallback_origin_get_custom_hostname_fallback_origin_args_doc}
class const GetCustomHostnameFallbackOriginArgs({
  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
