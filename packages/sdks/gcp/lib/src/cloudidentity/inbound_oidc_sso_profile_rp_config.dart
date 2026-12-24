// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InboundOidcSsoProfileRpConfig({
  /// OAuth2 client ID for OIDC. Must be set together with `clientSecret`.
  final pulumi.Input<String?>? clientId,

  /// Input only. OAuth2 client secret for OIDC. Must be set together with `clientId`.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? clientSecret,

  /// (Output)
  /// The URL(s) that this client may use in authentication requests.
  final pulumi.Input<List<String>?>? redirectUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'redirectUris': ?redirectUris,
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
      redirectUris: pulumi.decodeOptionalInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
