// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_integration_aws_aws_iam_role.dart';

class const ZeroTrustCasbIntegrationAws({
  /// Authenticate by delegating to a cross-account IAM role.
  final pulumi.Input<ZeroTrustCasbIntegrationAwsAwsIamRole?>? awsIamRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsIamRole':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationAwsAwsIamRole,
            Map<String, dynamic>
          >(awsIamRole, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsIamRole: pulumi.decodeOptionalObjectInput(
        map['awsIamRole'],
        ZeroTrustCasbIntegrationAwsAwsIamRole.fromMap,
      ),
    );
  }
}
