// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cookie_expiration_convention.dart';

/// The configuration settings of the session cookie's expiration.
class const CookieExpiration({
  /// The convention used when determining the session cookie's expiration.
  final pulumi.Input<CookieExpirationConvention?>? convention,

  /// The time after the request is made when the session cookie should expire.
  final pulumi.Input<String?>? timeToExpiration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'convention':
          ?pulumi.Input.mapOptionalInputValue<
            CookieExpirationConvention,
            String
          >(convention, (value) => value.wireValue),
      'timeToExpiration': ?timeToExpiration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      convention: pulumi.decodeEnumOptionalInput(
        map['convention'],
        CookieExpirationConvention.fromValue,
      ),
      timeToExpiration: pulumi.decodeOptionalInput(
        map['timeToExpiration'],
        pulumi.decodeString,
      ),
    );
  }
}
