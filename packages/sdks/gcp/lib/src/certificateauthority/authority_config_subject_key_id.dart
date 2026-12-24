// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthorityConfigSubjectKeyId({
  /// The value of the KeyId in lowercase hexadecimal.
  ///
  /// &lt;a name="nestedConfigX509Config"&gt;&lt;/a&gt;The `x509Config` block supports:
  final pulumi.Input<String?>? keyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyId': ?keyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
    );
  }
}
