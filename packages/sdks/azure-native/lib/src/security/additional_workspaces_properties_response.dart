// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the additional workspaces.
class AdditionalWorkspacesPropertiesResponse {
  /// List of data types sent to workspace
  final pulumi.Input<List<String>?>? dataTypes;

  /// Workspace type.
  final pulumi.Input<String?>? type;

  /// Workspace resource id
  final pulumi.Input<String?>? workspace;

  /// Creates a new [AdditionalWorkspacesPropertiesResponse].
  /// [dataTypes] List of data types sent to workspace
  /// [type] Workspace type.
  /// [workspace] Workspace resource id
  new({this.dataTypes, pulumi.Input<String?>? type, this.workspace})
    : type = type ?? pulumi.Input.fromValue('Sentinel');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTypes': ?dataTypes,
      'type': ?type,
      'workspace': ?workspace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataTypes: pulumi.decodeOptionalInput(
        map['dataTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      workspace: pulumi.decodeOptionalInput(
        map['workspace'],
        pulumi.decodeString,
      ),
    );
  }
}
