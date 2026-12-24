// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultUserSettingsCanvasAppSettingsModelRegisterSettings({
  /// ARN of the SageMaker AI model registry account. Required only to register model versions created by a different SageMaker AI Canvas AWS account than the AWS account in which SageMaker AI model registry is set up.
  final pulumi.Input<String?>? crossAccountModelRegisterRoleArn,

  /// Describes whether the integration to the model registry is enabled or disabled in the Canvas application. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossAccountModelRegisterRoleArn': ?crossAccountModelRegisterRoleArn,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossAccountModelRegisterRoleArn: pulumi.decodeOptionalInput(
        map['crossAccountModelRegisterRoleArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
