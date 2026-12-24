// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServicePrincipalInformationResponse({
  /// The application ID, also known as client ID, of the service principal.
  required final pulumi.Input<String> applicationId,

  /// The password of the service principal.
  required final pulumi.Input<String> password,

  /// The principal ID, also known as the object ID, of the service principal.
  required final pulumi.Input<String> principalId,

  /// The tenant ID, also known as the directory ID, of the tenant in which the service principal is created.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'password': password,
      'principalId': principalId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
