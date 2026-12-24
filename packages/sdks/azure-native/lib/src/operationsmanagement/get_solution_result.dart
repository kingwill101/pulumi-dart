// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'solution_plan_response.dart';
import 'solution_properties_response.dart';

/// Result data returned by getSolution.
class const GetSolutionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// Resource location
  final String? location,

  /// Resource name.
  final String? name,

  /// Plan for solution object supported by the OperationsManagement resource provider.
  final SolutionPlanResponse? plan,

  /// Properties for solution object supported by the OperationsManagement resource provider.
  final SolutionPropertiesResponse? properties,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'plan': ?plan?.toMap(),
      'properties': ?properties?.toMap(),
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
      plan: pulumi.decodeNullableObject(
        map['plan'],
        SolutionPlanResponse.fromMap,
      ),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        SolutionPropertiesResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
