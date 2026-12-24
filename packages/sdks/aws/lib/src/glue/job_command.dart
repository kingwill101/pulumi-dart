// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobCommand({
  /// Name of the job command. Defaults to `glueetl`. Use `pythonshell` for Python Shell Job Type, `glueray` for Ray Job Type, or `gluestreaming` for Streaming Job Type. `maxCapacity` needs to be set if `pythonshell` is chosen.
  final pulumi.Input<String?>? name,

  /// Python version being used to execute a Python shell job. Allowed values are 2, 3 or 3.9. Version 3 refers to Python 3.11 when `glueVersion` is set to 5.0.
  final pulumi.Input<String?>? pythonVersion,

  /// In Ray jobs, runtime is used to specify the versions of Ray, Python and additional libraries available in your environment. This field is not used in other job types. For supported runtime environment values, see [Working with Ray jobs](https://docs.aws.amazon.com/glue/latest/dg/ray-jobs-section.html#author-job-ray-runtimes) in the Glue Developer Guide.
  final pulumi.Input<String?>? runtime,

  /// S3 path to a script that executes a job.
  required final pulumi.Input<String> scriptLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'pythonVersion': ?pythonVersion,
      'runtime': ?runtime,
      'scriptLocation': scriptLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pythonVersion: pulumi.decodeOptionalInput(
        map['pythonVersion'],
        pulumi.decodeString,
      ),
      runtime: pulumi.decodeOptionalInput(map['runtime'], pulumi.decodeString),
      scriptLocation: pulumi.decodeInput(
        map['scriptLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
