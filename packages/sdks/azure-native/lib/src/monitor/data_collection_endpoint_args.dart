// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_endpoint_network_acls.dart';
import 'data_collection_endpoint_resource_identity.dart';

/// {@template pulumi_monitor_data_collection_endpoint_args_doc}
/// The set of arguments for DataCollectionEndpoint.
/// {@endtemplate}
/// {@macro pulumi_monitor_data_collection_endpoint_args_doc}
class const DataCollectionEndpointArgs({
  /// The name of the data collection endpoint. The name is case insensitive.
  final pulumi.Input<String?>? dataCollectionEndpointName,

  /// Description of the data collection endpoint.
  final pulumi.Input<String?>? description,

  /// Managed service identity of the resource.
  final pulumi.Input<DataCollectionEndpointResourceIdentity?>? identity,

  /// The immutable ID of this data collection endpoint resource. This property is READ-ONLY.
  final pulumi.Input<String?>? immutableId,

  /// The kind of the resource.
  final pulumi.Input<dynamic>? kind,

  /// The geo-location where the resource lives.
  final pulumi.Input<String?>? location,

  /// Network access control rules for the endpoints.
  final pulumi.Input<DataCollectionEndpointNetworkAcls?>? networkAcls,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpointName': ?dataCollectionEndpointName,
      'description': ?description,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionEndpointResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'immutableId': ?immutableId,
      'kind': ?kind,
      'location': ?location,
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionEndpointNetworkAcls,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectionEndpointName: pulumi.decodeOptionalInput(
        map['dataCollectionEndpointName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        DataCollectionEndpointResourceIdentity.fromMap,
      ),
      immutableId: pulumi.decodeOptionalInput(
        map['immutableId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        DataCollectionEndpointNetworkAcls.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
