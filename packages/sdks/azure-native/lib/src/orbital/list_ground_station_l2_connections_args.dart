// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_orbital_list_ground_station_l2_connections_args_doc}
/// Arguments for listGroundStationL2Connections.
/// {@endtemplate}
/// {@macro pulumi_orbital_list_ground_station_l2_connections_args_doc}
class const ListGroundStationL2ConnectionsArgs({
  /// Ground Station name.
  required final pulumi.Input<String> groundStationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groundStationName': groundStationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groundStationName: pulumi.decodeInput(
        map['groundStationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
