// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayAuthenticationCertificate({
  /// The contents of the Authentication Certificate which should be used.
  required final pulumi.Input<String> data,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The Name of the Authentication Certificate to use.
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
