// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_identity.dart';
import 'experiment_selector.dart';
import 'experiment_step.dart';

/// {@template pulumi_chaosstudio_experiment_experiment_args_doc}
/// The set of arguments for Experiment.
/// {@endtemplate}
/// {@macro pulumi_chaosstudio_experiment_experiment_args_doc}
class const ExperimentArgs({
  /// A `identity` block as defined below.
  final pulumi.Input<ExperimentIdentity?>? identity,

  /// The Azure Region where the Chaos Studio Experiment should exist. Changing this forces a new Chaos Studio Experiment to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Chaos Studio Experiment. Changing this forces a new Chaos Studio Experiment to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Chaos Studio Experiment should exist. Changing this forces a new Chaos Studio Experiment to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// One or more `selectors` blocks as defined below.
  required final pulumi.Input<List<ExperimentSelector>> selectors,

  /// One or more `steps` blocks as defined below.
  required final pulumi.Input<List<ExperimentStep>> steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'selectors':
          pulumi.Input.mapInputValue<
            List<ExperimentSelector>,
            List<Map<String, dynamic>>
          >(
            selectors,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'steps':
          pulumi.Input.mapInputValue<
            List<ExperimentStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<ExperimentStep, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ExperimentIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      selectors: pulumi.decodeInput(
        map['selectors'],
        (value) => pulumi.decodeObjectList(value, ExperimentSelector.fromMap),
      ),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, ExperimentStep.fromMap),
      ),
    );
  }
}
