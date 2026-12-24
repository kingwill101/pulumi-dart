// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_enclave_connection_args_doc}
/// The set of arguments for EnclaveConnection.
/// {@endtemplate}
/// {@macro pulumi_mission_enclave_connection_args_doc}
class const EnclaveConnectionArgs({
  /// Community Resource Id.
  required final pulumi.Input<String> communityResourceId,

  /// Destination Endpoint Resource Id.
  required final pulumi.Input<String> destinationEndpointId,

  /// The name of the Enclave Connection Resource
  final pulumi.Input<String?>? enclaveConnectionName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Source CIDR.
  final pulumi.Input<String?>? sourceCidr,

  /// Source Resource Id.
  required final pulumi.Input<String> sourceResourceId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityResourceId': communityResourceId,
      'destinationEndpointId': destinationEndpointId,
      'enclaveConnectionName': ?enclaveConnectionName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sourceCidr': ?sourceCidr,
      'sourceResourceId': sourceResourceId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityResourceId: pulumi.decodeInput(
        map['communityResourceId'],
        pulumi.decodeString,
      ),
      destinationEndpointId: pulumi.decodeInput(
        map['destinationEndpointId'],
        pulumi.decodeString,
      ),
      enclaveConnectionName: pulumi.decodeOptionalInput(
        map['enclaveConnectionName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceCidr: pulumi.decodeOptionalInput(
        map['sourceCidr'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
