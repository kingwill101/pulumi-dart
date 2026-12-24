// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracledatabase_get_odb_network_get_odb_network_args_doc}
/// Arguments for getOdbNetwork.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_get_odb_network_get_odb_network_args_doc}
class const GetOdbNetworkArgs({
  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// The ID of the ODB Network.
  required final pulumi.Input<String> odbNetworkId,

  /// The project to which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'odbNetworkId': odbNetworkId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      odbNetworkId: pulumi.decodeInput(
        map['odbNetworkId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
