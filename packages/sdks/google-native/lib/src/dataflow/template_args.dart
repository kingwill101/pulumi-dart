// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_environment.dart';

/// {@template pulumi_dataflow_v1b3_template_args_doc}
/// The set of arguments for Template.
/// {@endtemplate}
/// {@macro pulumi_dataflow_v1b3_template_args_doc}
class const TemplateArgs({
  /// The runtime environment for the job.
  final pulumi.Input<RuntimeEnvironment?>? environment,

  /// A Cloud Storage path to the template from which to create the job. Must be a valid Cloud Storage URL, beginning with `gs://`.
  required final pulumi.Input<String> gcsPath,

  /// The job name to use for the created job.
  required final pulumi.Input<String> jobName,

  /// The [regional endpoint] (https://cloud.google.com/dataflow/docs/concepts/regional-endpoints) to which to direct the request.
  final pulumi.Input<String?>? location,

  /// The runtime parameters to pass to the job.
  final pulumi.Input<Map<String, String>?>? parameters,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeEnvironment,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'gcsPath': gcsPath,
      'jobName': jobName,
      'location': ?location,
      'parameters': ?parameters,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        RuntimeEnvironment.fromMap,
      ),
      gcsPath: pulumi.decodeInput(map['gcsPath'], pulumi.decodeString),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
