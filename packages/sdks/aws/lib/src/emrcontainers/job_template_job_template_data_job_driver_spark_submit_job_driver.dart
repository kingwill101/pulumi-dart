// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateJobTemplateDataJobDriverSparkSubmitJobDriver({
  /// The entry point of job application.
  required final pulumi.Input<String> entryPoint,

  /// The arguments for job application.
  final pulumi.Input<List<String>?>? entryPointArguments,

  /// The Spark submit parameters that are used for job runs.
  final pulumi.Input<String?>? sparkSubmitParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entryPoint': entryPoint,
      'entryPointArguments': ?entryPointArguments,
      'sparkSubmitParameters': ?sparkSubmitParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entryPoint: pulumi.decodeInput(map['entryPoint'], pulumi.decodeString),
      entryPointArguments: pulumi.decodeOptionalInput(
        map['entryPointArguments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sparkSubmitParameters: pulumi.decodeOptionalInput(
        map['sparkSubmitParameters'],
        pulumi.decodeString,
      ),
    );
  }
}
