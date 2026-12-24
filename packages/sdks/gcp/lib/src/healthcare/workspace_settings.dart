// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceSettings({
  /// Project IDs for data projects hosted in a workspace.
  required final pulumi.Input<List<String>> dataProjectIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataProjectIds': dataProjectIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataProjectIds: pulumi.decodeInput(
        map['dataProjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
