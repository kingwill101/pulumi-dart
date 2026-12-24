// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';

/// Desired outbound IP resources for the cluster load balancer.
class const ManagedClusterLoadBalancerProfileOutboundIPs({
  /// A list of public IP resources.
  final pulumi.Input<List<ResourceReference>?>? publicIPs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicIPs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceReference>,
            List<Map<String, dynamic>>
          >(
            publicIPs,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicIPs: pulumi.decodeOptionalInput(
        map['publicIPs'],
        (value) => pulumi.decodeObjectList(value, ResourceReference.fromMap),
      ),
    );
  }
}
