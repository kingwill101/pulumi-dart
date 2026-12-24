// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_autonomous_database_admin_password_source_customer_managed_aws_secret.dart';

class const GetAutonomousDatabaseAdminPasswordSource({
  /// Customer-managed AWS Secrets Manager configuration.
  required final pulumi.Input<
    List<GetAutonomousDatabaseAdminPasswordSourceCustomerManagedAwsSecret>
  >
  customerManagedAwsSecrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedAwsSecrets':
          pulumi.Input.mapInputValue<
            List<
              GetAutonomousDatabaseAdminPasswordSourceCustomerManagedAwsSecret
            >,
            List<Map<String, dynamic>>
          >(
            customerManagedAwsSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabaseAdminPasswordSourceCustomerManagedAwsSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedAwsSecrets: pulumi.decodeInput(
        map['customerManagedAwsSecrets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseAdminPasswordSourceCustomerManagedAwsSecret
              .fromMap,
        ),
      ),
    );
  }
}
