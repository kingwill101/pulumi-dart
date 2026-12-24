// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_deployment_model_properties_response.dart';
import 'workload_deployment_model_response_system_data.dart';

/// Result data returned by getWorkloadDeployment.
class const GetWorkloadDeploymentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the Id of the resource.
  final String? id,

  /// Gets or sets the name of the resource.
  final String? name,

  /// Workload deployment model properties.
  final WorkloadDeploymentModelPropertiesResponse? properties,
  final WorkloadDeploymentModelResponseSystemData? systemData,

  /// Gets or sets the resource tags.
  final Map<String, String>? tags,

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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        WorkloadDeploymentModelPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        WorkloadDeploymentModelResponseSystemData.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
