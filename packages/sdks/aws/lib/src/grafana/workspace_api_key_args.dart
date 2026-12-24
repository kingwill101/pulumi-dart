// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_grafana_workspace_api_key_workspace_api_key_args_doc}
/// The set of arguments for WorkspaceApiKey.
/// {@endtemplate}
/// {@macro pulumi_grafana_workspace_api_key_workspace_api_key_args_doc}
class const WorkspaceApiKeyArgs({
  /// Name of the API key. Key names must be unique to the workspace.
  required final pulumi.Input<String> keyName,

  /// Permission level of the API key. Valid values are `VIEWER`, `EDITOR`, or `ADMIN`.
  required final pulumi.Input<String> keyRole,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Time in seconds until the API key expires. Keys can be valid for up to 30 days.
  required final pulumi.Input<int> secondsToLive,

  /// ID of the workspace that the API key is valid for.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'keyRole': keyRole,
      'region': ?region,
      'secondsToLive': secondsToLive,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyRole: pulumi.decodeInput(map['keyRole'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondsToLive: pulumi.decodeInput(map['secondsToLive'], pulumi.decodeInt),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
