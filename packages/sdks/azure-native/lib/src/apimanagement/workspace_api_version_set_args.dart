// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_workspace_api_version_set_args_doc}
/// The set of arguments for WorkspaceApiVersionSet.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_api_version_set_args_doc}
class const WorkspaceApiVersionSetArgs({
  /// Description of API Version Set.
  final pulumi.Input<String?>? description,

  /// Name of API Version Set
  required final pulumi.Input<String> displayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Name of HTTP header parameter that indicates the API Version if versioningScheme is set to `header`.
  final pulumi.Input<String?>? versionHeaderName,

  /// Name of query parameter that indicates the API Version if versioningScheme is set to `query`.
  final pulumi.Input<String?>? versionQueryName,

  /// Api Version Set identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? versionSetId,

  /// An value that determines where the API Version identifier will be located in a HTTP request.
  required final pulumi.Input<dynamic> versioningScheme,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'versionHeaderName': ?versionHeaderName,
      'versionQueryName': ?versionQueryName,
      'versionSetId': ?versionSetId,
      'versioningScheme': versioningScheme,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      versionHeaderName: pulumi.decodeOptionalInput(
        map['versionHeaderName'],
        pulumi.decodeString,
      ),
      versionQueryName: pulumi.decodeOptionalInput(
        map['versionQueryName'],
        pulumi.decodeString,
      ),
      versionSetId: pulumi.decodeOptionalInput(
        map['versionSetId'],
        pulumi.decodeString,
      ),
      versioningScheme: pulumi.decodeInput(
        map['versioningScheme'],
        (value) => value,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
