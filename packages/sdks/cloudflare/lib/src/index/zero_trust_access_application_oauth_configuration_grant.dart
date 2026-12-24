// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessApplicationOauthConfigurationGrant({
  /// The lifetime of the access token. Must be in the format `300ms` or `2h45m`. Valid time units are ns, us (or µs), ms, s, m, h.
  final pulumi.Input<String?>? accessTokenLifetime,

  /// The duration of the OAuth session. Must be in the format `300ms` or `2h45m`. Valid time units are ns, us (or µs), ms, s, m, h.
  final pulumi.Input<String?>? sessionDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenLifetime': ?accessTokenLifetime,
      'sessionDuration': ?sessionDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenLifetime: pulumi.decodeOptionalInput(
        map['accessTokenLifetime'],
        pulumi.decodeString,
      ),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
