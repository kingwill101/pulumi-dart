// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hierarchy, to tag Sites / Hierarchy Provider nodes with what they represent
class const HierarchyResponse({
  /// Description of Hierarchy
  required final pulumi.Input<String> description,

  /// Name of Hierarchy
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
