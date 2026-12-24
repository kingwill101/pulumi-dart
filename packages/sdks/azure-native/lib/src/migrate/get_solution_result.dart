// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'solution_properties_response.dart';

/// Result data returned by getSolution.
class const GetSolutionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the ETAG for optimistic concurrency control.
  final String? etag,

  /// Gets the relative URL to get to this REST resource.
  final String? id,

  /// Gets the name of this REST resource.
  final String? name,

  /// Gets or sets the properties of the solution.
  final SolutionPropertiesResponse? properties,

  /// Gets the type of this REST resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        SolutionPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
