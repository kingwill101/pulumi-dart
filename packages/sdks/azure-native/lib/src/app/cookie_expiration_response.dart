// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the session cookie's expiration.
class const CookieExpirationResponse({
  /// The convention used when determining the session cookie's expiration.
  final pulumi.Input<String?>? convention,

  /// The time after the request is made when the session cookie should expire.
  final pulumi.Input<String?>? timeToExpiration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'convention': ?convention,
      'timeToExpiration': ?timeToExpiration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      convention: pulumi.decodeOptionalInput(
        map['convention'],
        pulumi.decodeString,
      ),
      timeToExpiration: pulumi.decodeOptionalInput(
        map['timeToExpiration'],
        pulumi.decodeString,
      ),
    );
  }
}
