// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intercept_endpoint_group_connected_deployment_group_location.dart';

class const InterceptEndpointGroupConnectedDeploymentGroup({
  /// (Output)
  /// The list of locations where the deployment group is present.
  /// Structure is documented below.
  final pulumi.Input<
    List<InterceptEndpointGroupConnectedDeploymentGroupLocation>?
  >?
  locations,

  /// (Output)
  /// The connected deployment group's resource name, for example:
  /// `projects/123456789/locations/global/interceptDeploymentGroups/my-dg`.
  /// See https://google.aip.dev/124.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterceptEndpointGroupConnectedDeploymentGroupLocation>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  InterceptEndpointGroupConnectedDeploymentGroupLocation,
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
          InterceptEndpointGroupConnectedDeploymentGroupLocation.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
