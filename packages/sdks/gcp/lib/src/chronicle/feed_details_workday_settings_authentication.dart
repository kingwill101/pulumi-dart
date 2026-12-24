// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsWorkdaySettingsAuthentication({
  /// Client ID.
  final pulumi.Input<String?>? clientId,

  /// Client Secret.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? clientSecret,

  /// Refresh Token.
  final pulumi.Input<String?>? refreshToken,

  /// The access token used to authenticate against Workday. This field is called
  /// "secret" to maintain backwards compatibility. Workday was (only) configured
  /// using username (which was unused) and secret (which is used as the access
  /// token). Either this field or all of the other OAuth fields below must be
  /// specified.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? secret,

  /// Token endpoint to get the OAuth token from.
  final pulumi.Input<String?>? tokenEndpoint,

  /// Username. This is unused: Workday feeds were originally configured using a
  /// username and secret authentication method, but only the secret field was
  /// used, and it was used to supply the OAuth access token.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'refreshToken': ?refreshToken,
      'secret': ?secret,
      'tokenEndpoint': ?tokenEndpoint,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
