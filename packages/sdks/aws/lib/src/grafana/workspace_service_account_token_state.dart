// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkspaceServiceAccountToken resources.
class const WorkspaceServiceAccountTokenState({
  /// When the service account token was created.
  final pulumi.Input<String?>? createdAt,

  /// When the service account token will expire.
  final pulumi.Input<String?>? expiresAt,

  /// Key for the service account token. Used when making calls to the Grafana HTTP APIs to authenticate and authorize the requests.
  final pulumi.Input<String?>? key,

  /// Name for the token to create. The name must be unique within the workspace.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Sets how long the token will be valid, in seconds. You can set the time up to 30 days in the future.
  final pulumi.Input<int?>? secondsToLive,

  /// ID of the service account for which to create a token.
  final pulumi.Input<String?>? serviceAccountId,

  /// Identifier of the service account token in the given Grafana workspace.
  final pulumi.Input<String?>? serviceAccountTokenId,

  /// Grafana workspace with which the service account token is associated.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'expiresAt': ?expiresAt,
      'key': ?key,
      'name': ?name,
      'region': ?region,
      'secondsToLive': ?secondsToLive,
      'serviceAccountId': ?serviceAccountId,
      'serviceAccountTokenId': ?serviceAccountTokenId,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondsToLive: pulumi.decodeOptionalInput(
        map['secondsToLive'],
        pulumi.decodeInt,
      ),
      serviceAccountId: pulumi.decodeOptionalInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
      serviceAccountTokenId: pulumi.decodeOptionalInput(
        map['serviceAccountTokenId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
