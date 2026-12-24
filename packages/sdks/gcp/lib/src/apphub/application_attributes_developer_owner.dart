// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationAttributesDeveloperOwner({
  /// Optional. Contact's name.
  final pulumi.Input<String?>? displayName,

  /// Required. Email address of the contacts.
  required final pulumi.Input<String> email,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'displayName': ?displayName, 'email': email};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
    );
  }
}
