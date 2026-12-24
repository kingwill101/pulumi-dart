// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessSkillAwsSkills({
  /// List of glob patterns to filter allowed skills (e.g., `["core-skills/*"]`).
  final pulumi.Input<List<String>?>? paths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'paths': ?paths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
