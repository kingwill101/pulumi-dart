// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProjectProject({
  /// Creation time in RFC3339 UTC "Zulu" format.
  required final pulumi.Input<String> createTime,

  /// A set of key/value label pairs assigned on a project.
  required final pulumi.Input<Map<String, String>> labels,

  /// The Project lifecycle state.
  required final pulumi.Input<String> lifecycleState,

  /// The optional user-assigned display name of the project.
  required final pulumi.Input<String> name,

  /// The numeric identifier of the project.
  required final pulumi.Input<String> number,

  /// An optional reference to a parent resource.
  required final pulumi.Input<Map<String, String>> parent,

  /// The project id of the project.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'labels': labels,
      'lifecycleState': lifecycleState,
      'name': name,
      'number': number,
      'parent': parent,
      'projectId': projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifecycleState: pulumi.decodeInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      number: pulumi.decodeInput(map['number'], pulumi.decodeString),
      parent: pulumi.decodeInput(
        map['parent'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
