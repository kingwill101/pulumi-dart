// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autonomous_database_admin_password_source_customer_managed_aws_secret.dart';

class const AutonomousDatabaseAdminPasswordSource({
  final pulumi.Input<
    AutonomousDatabaseAdminPasswordSourceCustomerManagedAwsSecret?
  >?
  customerManagedAwsSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedAwsSecret':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseAdminPasswordSourceCustomerManagedAwsSecret,
            Map<String, dynamic>
          >(customerManagedAwsSecret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedAwsSecret: pulumi.decodeOptionalObjectInput(
        map['customerManagedAwsSecret'],
        AutonomousDatabaseAdminPasswordSourceCustomerManagedAwsSecret.fromMap,
      ),
    );
  }
}
