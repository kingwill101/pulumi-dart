// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceBuildConfig({
  /// The base image used to build the function.
  required final pulumi.Input<String> baseImage,

  /// Sets whether the function will receive automatic base image updates.
  required final pulumi.Input<bool> enableAutomaticUpdates,

  /// User-provided build-time environment variables for the function.
  required final pulumi.Input<Map<String, String>> environmentVariables,

  /// The name of the function (as defined in source code) that will be executed. Defaults to the resource name suffix, if not specified. For backward compatibility, if function with given name is not found, then the system will try to use function named "function".
  required final pulumi.Input<String> functionTarget,

  /// Artifact Registry URI to store the built image.
  required final pulumi.Input<String> imageUri,

  /// The name of the Cloud Run v2 Service.
  required final pulumi.Input<String> name,

  /// Service account to be used for building the container. The format of this field is 'projects/{projectId}/serviceAccounts/{serviceAccountEmail}'.
  required final pulumi.Input<String> serviceAccount,

  /// The Cloud Storage bucket URI where the function source code is located.
  required final pulumi.Input<String> sourceLocation,

  /// Name of the Cloud Build Custom Worker Pool that should be used to build the Cloud Run function. The format of this field is 'projects/{project}/locations/{region}/workerPools/{workerPool}' where {project} and {region} are the project id and region respectively where the worker pool is defined and {workerPool} is the short name of the worker pool.
  required final pulumi.Input<String> workerPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseImage': baseImage,
      'enableAutomaticUpdates': enableAutomaticUpdates,
      'environmentVariables': environmentVariables,
      'functionTarget': functionTarget,
      'imageUri': imageUri,
      'name': name,
      'serviceAccount': serviceAccount,
      'sourceLocation': sourceLocation,
      'workerPool': workerPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseImage: pulumi.decodeInput(map['baseImage'], pulumi.decodeString),
      enableAutomaticUpdates: pulumi.decodeInput(
        map['enableAutomaticUpdates'],
        pulumi.decodeBool,
      ),
      environmentVariables: pulumi.decodeInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      functionTarget: pulumi.decodeInput(
        map['functionTarget'],
        pulumi.decodeString,
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      sourceLocation: pulumi.decodeInput(
        map['sourceLocation'],
        pulumi.decodeString,
      ),
      workerPool: pulumi.decodeInput(map['workerPool'], pulumi.decodeString),
    );
  }
}
