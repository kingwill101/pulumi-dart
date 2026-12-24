// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datastore_response.dart';
import 'identity_machine_learning_datastore_response.dart';
import 'sku_machine_learning_datastore_response.dart';

/// Result data returned by getMachineLearningDatastore.
class const GetMachineLearningDatastoreResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the resource ID.
  final String? id,

  /// The identity of the resource.
  final IdentityMachineLearningDatastoreResponse? identity,

  /// Specifies the location of the resource.
  final String? location,

  /// Specifies the name of the resource.
  final String? name,

  /// Datastore properties
  final DatastoreResponse? properties,

  /// The sku of the workspace.
  final SkuMachineLearningDatastoreResponse? sku,

  /// Contains resource tags defined as key/value pairs.
  final Map<String, String>? tags,

  /// Specifies the type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityMachineLearningDatastoreResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        DatastoreResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        SkuMachineLearningDatastoreResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
