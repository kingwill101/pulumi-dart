// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_env_var_response.dart';

/// The spec of a Python packaged code.
class const GoogleCloudAiplatformV1beta1PythonPackageSpecResponse({
  /// Command line arguments to be passed to the Python task.
  required final pulumi.Input<List<String>> args,

  /// Environment variables to be passed to the python module. Maximum limit is 100.
  required final pulumi.Input<List<GoogleCloudAiplatformV1beta1EnvVarResponse>>
  env,

  /// The URI of a container image in Artifact Registry that will run the provided Python package. Vertex AI provides a wide range of executor images with pre-installed packages to meet users' various use cases. See the list of [pre-built containers for training](https://cloud.google.com/vertex-ai/docs/training/pre-built-containers). You must use an image from this list.
  required final pulumi.Input<String> executorImageUri,

  /// The Google Cloud Storage location of the Python package files which are the training program and its dependent packages. The maximum number of package URIs is 100.
  required final pulumi.Input<List<String>> packageUris,

  /// The Python module name to run after installing the packages.
  required final pulumi.Input<String> pythonModule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'env':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1beta1EnvVarResponse>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1EnvVarResponse,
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
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      env: pulumi.decodeInput(
        map['env'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1EnvVarResponse.fromMap,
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
