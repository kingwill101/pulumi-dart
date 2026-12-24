// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsAccessSettingsOauthSettings({
  /// OAuth 2.0 client ID used in the OAuth flow to generate an access token. If this field is set, you can skip obtaining the OAuth credentials in this.
  final pulumi.Input<String?>? clientId,

  /// OAuth secret paired with client ID.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? clientSecret,

  /// (Output)
  /// OAuth secret sha256 paired with client ID.
  final pulumi.Input<String?>? clientSecretSha256,

  /// Domain hint to send as hd=? parameter in OAuth request flow.
  /// Enables redirect to primary IDP by skipping Google's login screen.
  /// (https://developers.google.com/identity/protocols/OpenIDConnect#hd-param)
  /// Note: IAP does not verify that the id token's hd claim matches this value
  /// since access behavior is managed by IAM policies.
  /// * loginHint setting is not a replacement for access control. Always enforce an appropriate access policy if you want to restrict access to users outside your domain.
  final pulumi.Input<String?>? loginHint,

  /// List of client ids allowed to use IAP programmatically.
  final pulumi.Input<List<String>?>? programmaticClients,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'clientSecretSha256': ?clientSecretSha256,
      'loginHint': ?loginHint,
      'programmaticClients': ?programmaticClients,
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
      clientSecretSha256: pulumi.decodeOptionalInput(
        map['clientSecretSha256'],
        pulumi.decodeString,
      ),
      loginHint: pulumi.decodeOptionalInput(
        map['loginHint'],
        pulumi.decodeString,
      ),
      programmaticClients: pulumi.decodeOptionalInput(
        map['programmaticClients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
