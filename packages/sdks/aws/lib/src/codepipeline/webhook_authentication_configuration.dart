// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebhookAuthenticationConfiguration({
  /// A valid CIDR block for `IP` filtering. Required for `IP`.
  final pulumi.Input<String?>? allowedIpRange,

  /// The shared secret for the GitHub repository webhook. Set this as `secret` in your `githubRepositoryWebhook`'s `configuration` block. Required for `GITHUB_HMAC`.
  final pulumi.Input<String?>? secretToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIpRange': ?allowedIpRange,
      'secretToken': ?secretToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpRange: pulumi.decodeOptionalInput(
        map['allowedIpRange'],
        pulumi.decodeString,
      ),
      secretToken: pulumi.decodeOptionalInput(
        map['secretToken'],
        pulumi.decodeString,
      ),
    );
  }
}
