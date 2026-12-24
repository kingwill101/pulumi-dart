// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication certificates of an application gateway.
class const ApplicationGatewayAuthenticationCertificate({
  /// Certificate public data.
  final pulumi.Input<String?>? data,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the authentication certificate that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': ?data, 'id': ?id, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
