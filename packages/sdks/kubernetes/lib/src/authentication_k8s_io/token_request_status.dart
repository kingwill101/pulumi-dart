// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TokenRequestStatus is the result of a token request.
class const TokenRequestStatus({
  /// expirationTimestamp is the time of expiration of the returned token.
  required final pulumi.Input<String> expirationTimestamp,

  /// token is the opaque bearer token.
  required final pulumi.Input<String> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTimestamp': expirationTimestamp,
      'token': token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTimestamp: pulumi.decodeInput(
        map['expirationTimestamp'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
    );
  }
}
