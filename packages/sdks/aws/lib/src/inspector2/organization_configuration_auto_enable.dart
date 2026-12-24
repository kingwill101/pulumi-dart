// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationConfigurationAutoEnable({
  /// Whether code repository scans are automatically enabled for new members of your Amazon Inspector organization.
  final pulumi.Input<bool?>? codeRepository,

  /// Whether Amazon EC2 scans are automatically enabled for new members of your Amazon Inspector organization.
  required final pulumi.Input<bool> ec2,

  /// Whether Amazon ECR scans are automatically enabled for new members of your Amazon Inspector organization.
  required final pulumi.Input<bool> ecr,

  /// Whether Lambda Function scans are automatically enabled for new members of your Amazon Inspector organization.
  final pulumi.Input<bool?>? lambda,

  /// Whether AWS Lambda code scans are automatically enabled for new members of your Amazon Inspector organization. **Note:** Lambda code scanning requires Lambda standard scanning to be activated. Consequently, if you are setting this argument to `true`, you must also set the `lambda` argument to `true`. See [Scanning AWS Lambda functions with Amazon Inspector](https://docs.aws.amazon.com/inspector/latest/user/scanning-lambda.html#lambda-code-scans) for more information.
  final pulumi.Input<bool?>? lambdaCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeRepository': ?codeRepository,
      'ec2': ec2,
      'ecr': ecr,
      'lambda': ?lambda,
      'lambdaCode': ?lambdaCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeRepository: pulumi.decodeOptionalInput(
        map['codeRepository'],
        pulumi.decodeBool,
      ),
      ec2: pulumi.decodeInput(map['ec2'], pulumi.decodeBool),
      ecr: pulumi.decodeInput(map['ecr'], pulumi.decodeBool),
      lambda: pulumi.decodeOptionalInput(map['lambda'], pulumi.decodeBool),
      lambdaCode: pulumi.decodeOptionalInput(
        map['lambdaCode'],
        pulumi.decodeBool,
      ),
    );
  }
}
