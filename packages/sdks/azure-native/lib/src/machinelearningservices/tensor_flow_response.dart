// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TensorFlow distribution configuration.
class TensorFlowResponse {
  /// Enum to determine the job distribution type.
  /// Expected value is 'TensorFlow'.
  final pulumi.Input<String> distributionType;

  /// Number of parameter server tasks.
  final pulumi.Input<int?>? parameterServerCount;

  /// Number of workers. If not specified, will default to the instance count.
  final pulumi.Input<int?>? workerCount;

  /// Creates a new [TensorFlowResponse].
  /// [distributionType] Enum to determine the job distribution type.
  /// [parameterServerCount] Number of parameter server tasks.
  /// [workerCount] Number of workers. If not specified, will default to the instance count.
  new({
    required this.distributionType,
    pulumi.Input<int?>? parameterServerCount,
    this.workerCount,
  }) : parameterServerCount = parameterServerCount ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionType': distributionType,
      'parameterServerCount': ?parameterServerCount,
      'workerCount': ?workerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionType: pulumi.decodeInput(
        map['distributionType'],
        pulumi.decodeString,
      ),
      parameterServerCount: pulumi.decodeOptionalInput(
        map['parameterServerCount'],
        pulumi.decodeInt,
      ),
      workerCount: pulumi.decodeOptionalInput(
        map['workerCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
