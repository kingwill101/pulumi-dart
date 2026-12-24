// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityProfileCustomMirroringProfile({
  /// The target downstream Mirroring Deployment Groups.
  /// This field is used for Packet Broker mirroring endpoint groups to specify
  /// the deployment groups that the packet should be mirrored to by the broker.
  /// Format: projects/{project_id}/locations/global/mirroringDeploymentGroups/{deployment_group_id}
  final pulumi.Input<List<String>?>? mirroringDeploymentGroups,

  /// The target Mirroring Endpoint Group.
  /// When a mirroring rule with this security profile attached matches a packet,
  /// a replica will be mirrored to the location-local target in this group.
  /// Format: projects/{project_id}/locations/global/mirroringEndpointGroups/{endpoint_group_id}
  required final pulumi.Input<String> mirroringEndpointGroup,

  /// (Output)
  /// The type of the mirroring endpoint group this profile is attached to.
  /// Possible values:
  /// DIRECT
  /// BROKER
  final pulumi.Input<String?>? mirroringEndpointGroupType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mirroringDeploymentGroups': ?mirroringDeploymentGroups,
      'mirroringEndpointGroup': mirroringEndpointGroup,
      'mirroringEndpointGroupType': ?mirroringEndpointGroupType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mirroringDeploymentGroups: pulumi.decodeOptionalInput(
        map['mirroringDeploymentGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mirroringEndpointGroup: pulumi.decodeInput(
        map['mirroringEndpointGroup'],
        pulumi.decodeString,
      ),
      mirroringEndpointGroupType: pulumi.decodeOptionalInput(
        map['mirroringEndpointGroupType'],
        pulumi.decodeString,
      ),
    );
  }
}
