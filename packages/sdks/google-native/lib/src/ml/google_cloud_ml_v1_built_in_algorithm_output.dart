// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents output related to a built-in algorithm Job.
class const GoogleCloudMlV1BuiltInAlgorithmOutput({
  /// Framework on which the built-in algorithm was trained.
  final pulumi.Input<String?>? framework,

  /// The Cloud Storage path to the `model/` directory where the training job saves the trained model. Only set for successful jobs that don't use hyperparameter tuning.
  final pulumi.Input<String?>? modelPath,

  /// Python version on which the built-in algorithm was trained.
  final pulumi.Input<String?>? pythonVersion,

  /// AI Platform runtime version on which the built-in algorithm was trained.
  final pulumi.Input<String?>? runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'framework': ?framework,
      'modelPath': ?modelPath,
      'pythonVersion': ?pythonVersion,
      'runtimeVersion': ?runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      framework: pulumi.decodeOptionalInput(
        map['framework'],
        pulumi.decodeString,
      ),
      modelPath: pulumi.decodeOptionalInput(
        map['modelPath'],
        pulumi.decodeString,
      ),
      pythonVersion: pulumi.decodeOptionalInput(
        map['pythonVersion'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
