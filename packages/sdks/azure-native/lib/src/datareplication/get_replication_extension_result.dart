// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_extension_model_properties_response.dart';
import 'replication_extension_model_response_system_data.dart';

/// Result data returned by getReplicationExtension.
class const GetReplicationExtensionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the Id of the resource.
  final String? id,

  /// Gets or sets the name of the resource.
  final String? name,

  /// Replication extension model properties.
  final ReplicationExtensionModelPropertiesResponse? properties,
  final ReplicationExtensionModelResponseSystemData? systemData,

  /// Gets or sets the type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'systemData': ?systemData?.toMap(),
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        ReplicationExtensionModelPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        ReplicationExtensionModelResponseSystemData.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
