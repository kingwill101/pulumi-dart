// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupExternalId({
  /// The identifier issued to this resource by an external identity provider.
  final pulumi.Input<String?>? id,

  /// The issuer for an external identifier.
  final pulumi.Input<String?>? issuer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'issuer': ?issuer};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
    );
  }
}
