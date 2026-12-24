// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_response.dart';

/// Result data returned by getExperiment.
class const GetExperimentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The description of the details or intents of the Experiment
  final String? description,

  /// The state of the Experiment
  final String? enabledState,

  /// The endpoint A of an experiment
  final EndpointResponse? endpointA,

  /// The endpoint B of an experiment
  final EndpointResponse? endpointB,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Resource status.
  final String? resourceState,

  /// The uri to the Script used in the Experiment
  final String? scriptFileUri,

  /// The description of Experiment status from the server side
  final String? status,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'enabledState': ?enabledState,
      'endpointA': ?endpointA?.toMap(),
      'endpointB': ?endpointB?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceState': ?resourceState,
      'scriptFileUri': ?scriptFileUri,
      'status': ?status,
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
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabledState: pulumi.decodeOptional(
        map['enabledState'],
        pulumi.decodeString,
      ),
      endpointA: pulumi.decodeNullableObject(
        map['endpointA'],
        EndpointResponse.fromMap,
      ),
      endpointB: pulumi.decodeNullableObject(
        map['endpointB'],
        EndpointResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      scriptFileUri: pulumi.decodeOptional(
        map['scriptFileUri'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
