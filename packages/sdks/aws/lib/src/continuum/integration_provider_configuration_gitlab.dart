// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationProviderConfigurationGitlab({
  /// GitLab personal, group or project access token.
  required final pulumi.Input<String> accessToken,

  /// Time the GitLab access token expires. Not set when `tokenRotation` is `AUTOMATIC`.
  final pulumi.Input<String?>? expiresAt,

  /// HTTPS base URL of the GitLab instance.
  required final pulumi.Input<String> instanceUrl,

  /// Path of the GitLab group or project.
  required final pulumi.Input<String> targetPath,

  /// Type of the target. Valid values are `GROUP` and `PROJECT`.
  required final pulumi.Input<String> targetType,

  /// How the access token is rotated. `AUTOMATIC` when the token has the self-rotate scope, in which case Continuum manages the token; otherwise `NONE`.
  final pulumi.Input<String?>? tokenRotation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': accessToken,
      'expiresAt': ?expiresAt,
      'instanceUrl': instanceUrl,
      'targetPath': targetPath,
      'targetType': targetType,
      'tokenRotation': ?tokenRotation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeInput(map['accessToken'], pulumi.decodeString),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      instanceUrl: pulumi.decodeInput(map['instanceUrl'], pulumi.decodeString),
      targetPath: pulumi.decodeInput(map['targetPath'], pulumi.decodeString),
      targetType: pulumi.decodeInput(map['targetType'], pulumi.decodeString),
      tokenRotation: pulumi.decodeOptionalInput(
        map['tokenRotation'],
        pulumi.decodeString,
      ),
    );
  }
}
