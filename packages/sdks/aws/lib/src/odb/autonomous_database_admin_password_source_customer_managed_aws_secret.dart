// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseAdminPasswordSourceCustomerManagedAwsSecret({
  /// OCI identifier type used as the external ID when OCI assumes the customer-managed IAM role. Valid values are `databaseOcid`, `compartmentOcid`, and `tenantOcid`.
  required final pulumi.Input<String> externalIdType,

  /// ARN of the customer-managed IAM role OCI assumes to retrieve the secret. Its trust policy must allow the Oracle-managed service role to assume it.
  required final pulumi.Input<String> iamRoleArn,

  /// ARN of the AWS Secrets Manager secret containing the ADMIN password.
  required final pulumi.Input<String> secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIdType': externalIdType,
      'iamRoleArn': iamRoleArn,
      'secretArn': secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIdType: pulumi.decodeInput(
        map['externalIdType'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
    );
  }
}
