// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fabric_model_properties_response.dart';
import 'fabric_model_response_system_data.dart';

/// Result data returned by getFabric.
class const GetFabricResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the Id of the resource.
  final String? id,

  /// Gets or sets the location of the fabric.
  final String? location,

  /// Gets or sets the name of the resource.
  final String? name,

  /// Fabric model properties.
  final FabricModelPropertiesResponse? properties,
  final FabricModelResponseSystemData? systemData,

  /// Gets or sets the resource tags.
  final Map<String, String>? tags,

  /// Gets or sets the type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'systemData': ?systemData?.toMap(),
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        FabricModelPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        FabricModelResponseSystemData.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
