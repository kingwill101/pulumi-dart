// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomHostnamesResultOwnershipVerificationHttp({
  /// Token to be served.
  required final pulumi.Input<String> httpBody,

  /// The HTTP URL that will be checked during custom hostname verification and where the customer should host the token.
  required final pulumi.Input<String> httpUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'httpBody': httpBody, 'httpUrl': httpUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpBody: pulumi.decodeInput(map['httpBody'], pulumi.decodeString),
      httpUrl: pulumi.decodeInput(map['httpUrl'], pulumi.decodeString),
    );
  }
}
