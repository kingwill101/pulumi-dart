// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustOrganizationCustomPages({
  /// The uid of the custom page to use when a user is denied access after failing a non-identity rule.
  required final pulumi.Input<String> forbidden,

  /// The uid of the custom page to use when a user is denied access.
  required final pulumi.Input<String> identityDenied,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forbidden': forbidden,
      'identityDenied': identityDenied,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forbidden: pulumi.decodeInput(map['forbidden'], pulumi.decodeString),
      identityDenied: pulumi.decodeInput(
        map['identityDenied'],
        pulumi.decodeString,
      ),
    );
  }
}
