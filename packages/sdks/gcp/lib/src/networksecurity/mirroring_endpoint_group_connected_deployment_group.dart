// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mirroring_endpoint_group_connected_deployment_group_location.dart';

class const MirroringEndpointGroupConnectedDeploymentGroup({
  /// (Output)
  /// The list of locations where the deployment group is present.
  /// Structure is documented below.
  final pulumi.Input<
    List<MirroringEndpointGroupConnectedDeploymentGroupLocation>?
  >?
  locations,

  /// (Output)
  /// The connected deployment group's resource name, for example:
  /// `projects/123456789/locations/global/mirroringDeploymentGroups/my-dg`.
  /// See https://google.aip.dev/124.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            List<MirroringEndpointGroupConnectedDeploymentGroupLocation>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  MirroringEndpointGroupConnectedDeploymentGroupLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(
          value,
          MirroringEndpointGroupConnectedDeploymentGroupLocation.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
