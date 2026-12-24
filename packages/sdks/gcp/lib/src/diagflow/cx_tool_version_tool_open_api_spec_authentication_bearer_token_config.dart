// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxToolVersionToolOpenApiSpecAuthenticationBearerTokenConfig({
  /// Optional. The name of the SecretManager secret version resource storing the Bearer token. If this field is set, the `token` field will be ignored.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}
  final pulumi.Input<String?>? secretVersionForToken,

  /// Optional. The text token appended to the text Bearer to the request Authorization header.
  /// [Session parameters reference](https://cloud.google.com/dialogflow/cx/docs/concept/parameter#session-ref) can be used to pass the token dynamically, e.g. `$session.params.parameter-id`.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretVersionForToken': ?secretVersionForToken,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretVersionForToken: pulumi.decodeOptionalInput(
        map['secretVersionForToken'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
