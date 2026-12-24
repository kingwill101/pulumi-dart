// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_custom_job_job_spec_worker_pool_spec_python_package_spec_env.dart';

class const AiCustomJobJobSpecWorkerPoolSpecPythonPackageSpec({
  /// Command line arguments to be passed to the Python task.
  final pulumi.Input<List<String>?>? args,

  /// Environment variables to be passed to the python module. Maximum limit is 100.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiCustomJobJobSpecWorkerPoolSpecPythonPackageSpecEnv>?
  >?
  envs,

  /// The URI of a container image in Artifact Registry that will run the provided Python package.
  required final pulumi.Input<String> executorImageUri,

  /// The Google Cloud Storage location of the Python package files which are the training program and its dependent packages.
  required final pulumi.Input<List<String>> packageUris,

  /// The Python module name to run after installing the packages.
  required final pulumi.Input<String> pythonModule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiCustomJobJobSpecWorkerPoolSpecPythonPackageSpecEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  AiCustomJobJobSpecWorkerPoolSpecPythonPackageSpecEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executorImageUri': executorImageUri,
      'packageUris': packageUris,
      'pythonModule': pythonModule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiCustomJobJobSpecWorkerPoolSpecPythonPackageSpecEnv.fromMap,
        ),
      ),
      executorImageUri: pulumi.decodeInput(
        map['executorImageUri'],
        pulumi.decodeString,
      ),
      packageUris: pulumi.decodeInput(
        map['packageUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pythonModule: pulumi.decodeInput(
        map['pythonModule'],
        pulumi.decodeString,
      ),
    );
  }
}
