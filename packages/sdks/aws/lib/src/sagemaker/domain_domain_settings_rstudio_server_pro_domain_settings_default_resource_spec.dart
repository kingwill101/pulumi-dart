// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDomainSettingsRStudioServerProDomainSettingsDefaultResourceSpec({
  /// The instance type that the image version runs on.. For valid values see [SageMaker AI Instance Types](https://docs.aws.amazon.com/sagemaker/latest/dg/notebooks-available-instance-types.html).
  final pulumi.Input<String?>? instanceType,

  /// ARN of the Lifecycle Configuration attached to the Resource.
  final pulumi.Input<String?>? lifecycleConfigArn,

  /// The ARN of the SageMaker AI image that the image version belongs to.
  final pulumi.Input<String?>? sagemakerImageArn,

  /// The SageMaker AI Image Version Alias.
  final pulumi.Input<String?>? sagemakerImageVersionAlias,

  /// The ARN of the image version created on the instance.
  final pulumi.Input<String?>? sagemakerImageVersionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': ?instanceType,
      'lifecycleConfigArn': ?lifecycleConfigArn,
      'sagemakerImageArn': ?sagemakerImageArn,
      'sagemakerImageVersionAlias': ?sagemakerImageVersionAlias,
      'sagemakerImageVersionArn': ?sagemakerImageVersionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      lifecycleConfigArn: pulumi.decodeOptionalInput(
        map['lifecycleConfigArn'],
        pulumi.decodeString,
      ),
      sagemakerImageArn: pulumi.decodeOptionalInput(
        map['sagemakerImageArn'],
        pulumi.decodeString,
      ),
      sagemakerImageVersionAlias: pulumi.decodeOptionalInput(
        map['sagemakerImageVersionAlias'],
        pulumi.decodeString,
      ),
      sagemakerImageVersionArn: pulumi.decodeOptionalInput(
        map['sagemakerImageVersionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
