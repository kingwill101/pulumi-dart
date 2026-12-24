// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class SparkResourceConfigurationResponse {
  /// Optional type of VM used as supported by the compute target.
  final pulumi.Input<String?>? instanceType;

  /// Version of spark runtime used for the job.
  final pulumi.Input<String?>? runtimeVersion;

  /// Creates a new [SparkResourceConfigurationResponse].
  /// [instanceType] Optional type of VM used as supported by the compute target.
  /// [runtimeVersion] Version of spark runtime used for the job.
  new({this.instanceType, pulumi.Input<String?>? runtimeVersion})
    : runtimeVersion = runtimeVersion ?? pulumi.Input.fromValue('3.1');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': ?instanceType,
      'runtimeVersion': ?runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
