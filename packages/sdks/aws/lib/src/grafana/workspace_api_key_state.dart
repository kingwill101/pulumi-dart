// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkspaceApiKey resources.
class const WorkspaceApiKeyState({
  /// Key token in JSON format. Use this value as a bearer token to authenticate HTTP requests to the workspace.
  final pulumi.Input<String?>? key,

  /// Name of the API key. Key names must be unique to the workspace.
  final pulumi.Input<String?>? keyName,

  /// Permission level of the API key. Valid values are `VIEWER`, `EDITOR`, or `ADMIN`.
  final pulumi.Input<String?>? keyRole,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Time in seconds until the API key expires. Keys can be valid for up to 30 days.
  final pulumi.Input<int?>? secondsToLive,

  /// ID of the workspace that the API key is valid for.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'keyName': ?keyName,
      'keyRole': ?keyRole,
      'region': ?region,
      'secondsToLive': ?secondsToLive,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyRole: pulumi.decodeOptionalInput(map['keyRole'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondsToLive: pulumi.decodeOptionalInput(
        map['secondsToLive'],
        pulumi.decodeInt,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
