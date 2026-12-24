// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_response.dart';
import 'identity_machine_learning_dataset_response.dart';
import 'sku_machine_learning_dataset_response.dart';

/// Result data returned by getMachineLearningDataset.
class const GetMachineLearningDatasetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the resource ID.
  final String? id,

  /// The identity of the resource.
  final IdentityMachineLearningDatasetResponse? identity,

  /// Specifies the location of the resource.
  final String? location,

  /// Specifies the name of the resource.
  final String? name,

  /// Dataset properties
  final DatasetResponse? properties,

  /// The sku of the workspace.
  final SkuMachineLearningDatasetResponse? sku,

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
        IdentityMachineLearningDatasetResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        DatasetResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        SkuMachineLearningDatasetResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
