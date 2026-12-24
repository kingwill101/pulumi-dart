// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';

/// Desired outbound IP resources for the cluster load balancer.
class const ManagedClusterLoadBalancerProfileResponseOutboundIPs({
  /// A list of public IP resources.
  final pulumi.Input<List<ResourceReferenceResponse>?>? publicIPs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicIPs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            publicIPs,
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
      publicIPs: pulumi.decodeOptionalInput(
        map['publicIPs'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
    );
  }
}
