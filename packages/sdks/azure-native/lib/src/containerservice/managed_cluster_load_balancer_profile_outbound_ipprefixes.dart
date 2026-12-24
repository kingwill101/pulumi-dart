// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';

/// Desired outbound IP Prefix resources for the cluster load balancer.
class const ManagedClusterLoadBalancerProfileOutboundIPPrefixes({
  /// A list of public IP prefix resources.
  final pulumi.Input<List<ResourceReference>?>? publicIPPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicIPPrefixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceReference>,
            List<Map<String, dynamic>>
          >(
            publicIPPrefixes,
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
      publicIPPrefixes: pulumi.decodeOptionalInput(
        map['publicIPPrefixes'],
        (value) => pulumi.decodeObjectList(value, ResourceReference.fromMap),
      ),
    );
  }
}
