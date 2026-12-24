// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The network configuration group resource
class const ConfigurationGrouplistNetworkManagerEffectiveConnectivityConfigurationsResponse({
  /// A description of the network group.
  final pulumi.Input<String?>? description,

  /// Network group ID.
  final pulumi.Input<String?>? id,

  /// The type of the group member.
  final pulumi.Input<String?>? memberType,

  /// The provisioning state of the scope assignment resource.
  required final pulumi.Input<String> provisioningState,

  /// Unique identifier for this resource.
  required final pulumi.Input<String> resourceGuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'memberType': ?memberType,
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      memberType: pulumi.decodeOptionalInput(
        map['memberType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
    );
  }
}
