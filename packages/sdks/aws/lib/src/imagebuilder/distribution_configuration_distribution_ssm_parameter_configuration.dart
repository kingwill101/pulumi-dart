// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionConfigurationDistributionSsmParameterConfiguration({
  /// AWS account ID that will own the parameter in the given region. This account must be specified as a target account in the distribution settings.
  final pulumi.Input<String?>? amiAccountId,

  /// Data type of the SSM parameter. Valid values are `text` and `aws:ec2:image`. AWS recommends using `aws:ec2:image`.
  final pulumi.Input<String?>? dataType,

  /// Name of the SSM parameter that will store the AMI ID after distribution.
  required final pulumi.Input<String> parameterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiAccountId': ?amiAccountId,
      'dataType': ?dataType,
      'parameterName': parameterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiAccountId: pulumi.decodeOptionalInput(
        map['amiAccountId'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      parameterName: pulumi.decodeInput(
        map['parameterName'],
        pulumi.decodeString,
      ),
    );
  }
}
