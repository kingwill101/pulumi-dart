// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupAlternateIdentifierExternalId({
  /// The identifier issued to this resource by an external identity provider.
  required final pulumi.Input<String> id,

  /// The issuer for an external identifier.
  required final pulumi.Input<String> issuer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'issuer': issuer};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
    );
  }
}
