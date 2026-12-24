// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabasePropertiesCustomerContact({
  /// The email address used by Oracle to send notifications regarding databases
  /// and infrastructure.
  ///
  /// &lt;a name="nestedPropertiesApexDetails"&gt;&lt;/a&gt;The `apexDetails` block contains:
  required final pulumi.Input<String> email,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(email: pulumi.decodeInput(map['email'], pulumi.decodeString));
  }
}
