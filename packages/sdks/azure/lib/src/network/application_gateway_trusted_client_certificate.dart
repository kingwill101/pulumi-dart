// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayTrustedClientCertificate({
  /// The base-64 encoded certificate.
  required final pulumi.Input<String> data,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The name of the Trusted Client Certificate that is unique within this Application Gateway.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': data, 'id': ?id, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
