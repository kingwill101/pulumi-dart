// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthorizeVpcEndpointAccessAuthorizedPrincipal({
  /// IAM principal that is allowed to access to the domain.
  required final pulumi.Input<String> principal,

  /// Type of principal.
  required final pulumi.Input<String> principalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principal': principal,
      'principalType': principalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
    );
  }
}
