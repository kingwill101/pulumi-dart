// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OAuthAuthenticationResponse({
  /// Gets or sets the audience.
  final pulumi.Input<String?>? audience,

  /// Gets or sets the client identifier.
  final pulumi.Input<String?>? clientId,

  /// Gets or sets the secret, return value will always be empty.
  final pulumi.Input<String?>? secret,

  /// Gets or sets the tenant.
  final pulumi.Input<String?>? tenant,

  /// Gets or sets the HTTP authentication type.
  /// Expected value is 'ActiveDirectoryOAuth'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'clientId': ?clientId,
      'secret': ?secret,
      'tenant': ?tenant,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      tenant: pulumi.decodeOptionalInput(map['tenant'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
