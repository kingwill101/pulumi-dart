// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';

/// Desired outbound IP Prefix resources for the cluster load balancer.
class const ManagedClusterLoadBalancerProfileResponseOutboundIPPrefixes({
  /// A list of public IP prefix resources.
  final pulumi.Input<List<ResourceReferenceResponse>?>? publicIPPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicIPPrefixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            publicIPPrefixes,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicIPPrefixes: pulumi.decodeOptionalInput(
        map['publicIPPrefixes'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
    );
  }
}
