// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_argo_smart_routing_argo_smart_routing_args_doc}
/// The set of arguments for ArgoSmartRouting.
/// {@endtemplate}
/// {@macro pulumi_index_argo_smart_routing_argo_smart_routing_args_doc}
class const ArgoSmartRoutingArgs({
  /// Specifies the enablement value of Argo Smart Routing.
  /// Available values: "on", "off".
  required final pulumi.Input<String> value,

  /// Specifies the zone associated with the API call.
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
