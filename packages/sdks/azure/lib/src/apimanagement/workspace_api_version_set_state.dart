// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkspaceApiVersionSet resources.
class const WorkspaceApiVersionSetState({
  /// Specifies the ID of the API Management Workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementWorkspaceId,

  /// Specifies the description of the API Management Workspace API Version Set.
  final pulumi.Input<String?>? description,

  /// Specifies the display name of the API Management Workspace API Version Set.
  final pulumi.Input<String?>? displayName,

  /// Specifies the name of the API Management Workspace API Version Set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the header to read from inbound requests to determine the API version.
  final pulumi.Input<String?>? versionHeaderName,

  /// Specifies the name of the query string parameter to read from inbound requests to determine the API version.
  final pulumi.Input<String?>? versionQueryName,

  /// Specifies where in a request that the API Version should be read from. Possible values are `Header`, `Query` and `Segment`.
  final pulumi.Input<String?>? versioningScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementWorkspaceId': ?apiManagementWorkspaceId,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'versionHeaderName': ?versionHeaderName,
      'versionQueryName': ?versionQueryName,
      'versioningScheme': ?versioningScheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementWorkspaceId: pulumi.decodeOptionalInput(
        map['apiManagementWorkspaceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      versionHeaderName: pulumi.decodeOptionalInput(
        map['versionHeaderName'],
        pulumi.decodeString,
      ),
      versionQueryName: pulumi.decodeOptionalInput(
        map['versionQueryName'],
        pulumi.decodeString,
      ),
      versioningScheme: pulumi.decodeOptionalInput(
        map['versioningScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
