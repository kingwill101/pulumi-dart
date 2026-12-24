// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ResourceSpec
class const ResourceSpecResponse({
  /// The instance type that the image version runs on.
  final pulumi.Input<String?>? instanceType,

  /// The ARN of the SageMaker image that the image version belongs to.
  final pulumi.Input<String?>? sageMakerImageArn,

  /// The ARN of the image version created on the instance.
  final pulumi.Input<String?>? sageMakerImageVersionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': ?instanceType,
      'sageMakerImageArn': ?sageMakerImageArn,
      'sageMakerImageVersionArn': ?sageMakerImageVersionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      sageMakerImageArn: pulumi.decodeOptionalInput(
        map['sageMakerImageArn'],
        pulumi.decodeString,
      ),
      sageMakerImageVersionArn: pulumi.decodeOptionalInput(
        map['sageMakerImageVersionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
