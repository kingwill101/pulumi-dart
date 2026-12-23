// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetCloudExadataInfrastructureCustomerContactsToSendToOci {
  /// Email address of the contact.
  final pulumi.Input<String> email;

  /// Creates a new [GetCloudExadataInfrastructureCustomerContactsToSendToOci].
  /// [email] Email address of the contact.
  const GetCloudExadataInfrastructureCustomerContactsToSendToOci({
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
    };
  }

  factory GetCloudExadataInfrastructureCustomerContactsToSendToOci.fromMap(Map<String, dynamic> map) {
    return GetCloudExadataInfrastructureCustomerContactsToSendToOci(
      email: pulumi.Input.fromValue(map['email'] as String),
    );
  }
}
