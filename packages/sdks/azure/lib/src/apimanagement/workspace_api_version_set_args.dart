// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_workspace_api_version_set_workspace_api_version_set_args_doc}
/// The set of arguments for WorkspaceApiVersionSet.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_api_version_set_workspace_api_version_set_args_doc}
class const WorkspaceApiVersionSetArgs({
  /// Specifies the ID of the API Management Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementWorkspaceId,

  /// Specifies the description of the API Management Workspace API Version Set.
  final pulumi.Input<String?>? description,

  /// Specifies the display name of the API Management Workspace API Version Set.
  required final pulumi.Input<String> displayName,

  /// Specifies the name of the API Management Workspace API Version Set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the header to read from inbound requests to determine the API version.
  final pulumi.Input<String?>? versionHeaderName,

  /// Specifies the name of the query string parameter to read from inbound requests to determine the API version.
  final pulumi.Input<String?>? versionQueryName,

  /// Specifies where in a request that the API Version should be read from. Possible values are `Header`, `Query` and `Segment`.
  required final pulumi.Input<String> versioningScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementWorkspaceId': apiManagementWorkspaceId,
      'description': ?description,
      'displayName': displayName,
      'name': ?name,
      'versionHeaderName': ?versionHeaderName,
      'versionQueryName': ?versionQueryName,
      'versioningScheme': versioningScheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementWorkspaceId: pulumi.decodeInput(
        map['apiManagementWorkspaceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      versionHeaderName: pulumi.decodeOptionalInput(
        map['versionHeaderName'],
        pulumi.decodeString,
      ),
      versionQueryName: pulumi.decodeOptionalInput(
        map['versionQueryName'],
        pulumi.decodeString,
      ),
      versioningScheme: pulumi.decodeInput(
        map['versioningScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
