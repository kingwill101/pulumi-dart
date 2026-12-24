// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsSymantecEventExportSettingsAuthentication({
  /// Client ID.
  final pulumi.Input<String?>? clientId,

  /// Client Secret.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? clientSecret,

  /// Refresh Token.
  final pulumi.Input<String?>? refreshToken,

  /// Token endpoint to get the OAuth token from.
  final pulumi.Input<String?>? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'refreshToken': ?refreshToken,
      'tokenEndpoint': ?tokenEndpoint,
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
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
