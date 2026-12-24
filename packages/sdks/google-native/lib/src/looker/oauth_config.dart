// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Looker instance OAuth login settings.
class const OAuthConfig({
  /// Input only. Client ID from an external OAuth application. This is an input-only field, and thus will not be set in any responses.
  final pulumi.Input<String?>? clientId,

  /// Input only. Client secret from an external OAuth application. This is an input-only field, and thus will not be set in any responses.
  final pulumi.Input<String?>? clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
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
    );
  }
}
