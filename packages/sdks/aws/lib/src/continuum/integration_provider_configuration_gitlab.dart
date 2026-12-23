// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class IntegrationProviderConfigurationGitlab {
  /// GitLab personal, group or project access token.
  final pulumi.Input<String> accessToken;
  /// Time the GitLab access token expires. Not set when `tokenRotation` is `AUTOMATIC`.
  final pulumi.Input<String?>? expiresAt;
  /// HTTPS base URL of the GitLab instance.
  final pulumi.Input<String> instanceUrl;
  /// Path of the GitLab group or project.
  final pulumi.Input<String> targetPath;
  /// Type of the target. Valid values are `GROUP` and `PROJECT`.
  final pulumi.Input<String> targetType;
  /// How the access token is rotated. `AUTOMATIC` when the token has the self-rotate scope, in which case Continuum manages the token; otherwise `NONE`.
  final pulumi.Input<String?>? tokenRotation;

  /// Creates a new [IntegrationProviderConfigurationGitlab].
  /// [accessToken] GitLab personal, group or project access token.
  /// [expiresAt] Time the GitLab access token expires. Not set when `tokenRotation` is `AUTOMATIC`.
  /// [instanceUrl] HTTPS base URL of the GitLab instance.
  /// [targetPath] Path of the GitLab group or project.
  /// [targetType] Type of the target. Valid values are `GROUP` and `PROJECT`.
  /// [tokenRotation] How the access token is rotated. `AUTOMATIC` when the token has the self-rotate scope, in which case Continuum manages the token; otherwise `NONE`.
  const IntegrationProviderConfigurationGitlab({
    required this.accessToken,
    this.expiresAt,
    required this.instanceUrl,
    required this.targetPath,
    required this.targetType,
    this.tokenRotation,
  });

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

  factory IntegrationProviderConfigurationGitlab.fromMap(Map<String, dynamic> map) {
    return IntegrationProviderConfigurationGitlab(
      accessToken: pulumi.Input.fromValue(map['accessToken'] as String),
      expiresAt: (() { final guardedValue = map['expiresAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      instanceUrl: pulumi.Input.fromValue(map['instanceUrl'] as String),
      targetPath: pulumi.Input.fromValue(map['targetPath'] as String),
      targetType: pulumi.Input.fromValue(map['targetType'] as String),
      tokenRotation: (() { final guardedValue = map['tokenRotation']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
