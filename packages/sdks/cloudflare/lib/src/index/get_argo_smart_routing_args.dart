// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_argo_smart_routing_get_argo_smart_routing_args_doc}
/// Arguments for getArgoSmartRouting.
/// {@endtemplate}
/// {@macro pulumi_index_get_argo_smart_routing_get_argo_smart_routing_args_doc}
class const GetArgoSmartRoutingArgs({
  /// Specifies the zone associated with the API call.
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
