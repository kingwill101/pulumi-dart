// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecuritySolutionAdditionalWorkspace({
  /// A list of data types which sent to workspace. Possible values are `Alerts` and `RawEvents`.
  required final pulumi.Input<List<String>> dataTypes,

  /// The resource ID of the Log Analytics Workspace.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTypes': dataTypes,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataTypes: pulumi.decodeInput(
        map['dataTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
