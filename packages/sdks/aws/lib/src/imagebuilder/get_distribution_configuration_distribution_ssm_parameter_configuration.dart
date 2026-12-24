// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDistributionConfigurationDistributionSsmParameterConfiguration({
  /// The AWS account ID that own the parameter in the given region.
  required final pulumi.Input<String> amiAccountId,

  /// The data type of the SSM parameter.
  required final pulumi.Input<String> dataType,

  /// Name of the SSM parameter used to store the AMI ID after distribution.
  required final pulumi.Input<String> parameterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiAccountId': amiAccountId,
      'dataType': dataType,
      'parameterName': parameterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiAccountId: pulumi.decodeInput(
        map['amiAccountId'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      parameterName: pulumi.decodeInput(
        map['parameterName'],
        pulumi.decodeString,
      ),
    );
  }
}
