// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint.dart';

/// {@template pulumi_frontdoor_experiment_args_doc}
/// The set of arguments for Experiment.
/// {@endtemplate}
/// {@macro pulumi_frontdoor_experiment_args_doc}
class const ExperimentArgs({
  /// The description of the details or intents of the Experiment
  final pulumi.Input<String?>? description,

  /// The state of the Experiment
  final pulumi.Input<dynamic>? enabledState,

  /// The endpoint A of an experiment
  final pulumi.Input<Endpoint?>? endpointA,

  /// The endpoint B of an experiment
  final pulumi.Input<Endpoint?>? endpointB,

  /// The Experiment identifier associated with the Experiment
  final pulumi.Input<String?>? experimentName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The Profile identifier associated with the Tenant and Partner
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'enabledState': ?enabledState,
      'endpointA':
          ?pulumi.Input.mapOptionalInputValue<Endpoint, Map<String, dynamic>>(
            endpointA,
            (value) => value.toMap(),
          ),
      'endpointB':
          ?pulumi.Input.mapOptionalInputValue<Endpoint, Map<String, dynamic>>(
            endpointB,
            (value) => value.toMap(),
          ),
      'experimentName': ?experimentName,
      'location': ?location,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      endpointA: pulumi.decodeOptionalObjectInput(
        map['endpointA'],
        Endpoint.fromMap,
      ),
      endpointB: pulumi.decodeOptionalObjectInput(
        map['endpointB'],
        Endpoint.fromMap,
      ),
      experimentName: pulumi.decodeOptionalInput(
        map['experimentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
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
