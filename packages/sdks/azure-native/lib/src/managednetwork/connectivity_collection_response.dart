// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_network_group_response.dart';
import 'managed_network_peering_policy_response.dart';

/// The collection of Connectivity related groups and policies within the Managed Network
class const ConnectivityCollectionResponse({
  /// The collection of connectivity related Managed Network Groups within the Managed Network
  required final pulumi.Input<List<ManagedNetworkGroupResponse>> groups,

  /// The collection of Managed Network Peering Policies within the Managed Network
  required final pulumi.Input<List<ManagedNetworkPeeringPolicyResponse>>
  peerings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groups':
          pulumi.Input.mapInputValue<
            List<ManagedNetworkGroupResponse>,
            List<Map<String, dynamic>>
          >(
            groups,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedNetworkGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'peerings':
          pulumi.Input.mapInputValue<
            List<ManagedNetworkPeeringPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            peerings,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedNetworkPeeringPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeInput(
        map['groups'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedNetworkGroupResponse.fromMap),
      ),
      peerings: pulumi.decodeInput(
        map['peerings'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedNetworkPeeringPolicyResponse.fromMap,
        ),
      ),
    );
  }
}
