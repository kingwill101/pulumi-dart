// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomHostnameOwnershipVerificationHttp({
  /// Token to be served.
  final pulumi.Input<String?>? httpBody,

  /// The HTTP URL that will be checked during custom hostname verification and where the customer should host the token.
  final pulumi.Input<String?>? httpUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'httpBody': ?httpBody, 'httpUrl': ?httpUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpBody: pulumi.decodeOptionalInput(
        map['httpBody'],
        pulumi.decodeString,
      ),
      httpUrl: pulumi.decodeOptionalInput(map['httpUrl'], pulumi.decodeString),
    );
  }
}
