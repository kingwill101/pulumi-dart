// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1_get_experiment_args_doc}
/// Arguments for getExperiment.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1_get_experiment_args_doc}
class const GetExperimentArgs({
  required final pulumi.Input<String> experimentId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> tensorboardId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'experimentId': experimentId,
      'location': location,
      'project': ?project,
      'tensorboardId': tensorboardId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      experimentId: pulumi.decodeInput(
        map['experimentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tensorboardId: pulumi.decodeInput(
        map['tensorboardId'],
        pulumi.decodeString,
      ),
    );
  }
}
