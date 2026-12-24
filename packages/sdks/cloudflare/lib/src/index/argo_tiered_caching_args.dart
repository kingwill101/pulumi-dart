// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_argo_tiered_caching_argo_tiered_caching_args_doc}
/// The set of arguments for ArgoTieredCaching.
/// {@endtemplate}
/// {@macro pulumi_index_argo_tiered_caching_argo_tiered_caching_args_doc}
class const ArgoTieredCachingArgs({
  /// Enables or disables Tiered Cache.
  /// Available values: "on", "off".
  required final pulumi.Input<String> value,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': value, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
