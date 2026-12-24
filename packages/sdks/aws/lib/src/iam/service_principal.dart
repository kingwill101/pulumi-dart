// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IAM roles that can be assumed by an AWS service are called service roles. Service roles must include a trust policy. A service principal is an identifier that is used to grant permissions to a service.
class const ServicePrincipal({
  /// The service principal identifier.
  required final pulumi.Input<dynamic> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'Service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(service: pulumi.decodeInput(map['Service'], (value) => value));
  }
}
