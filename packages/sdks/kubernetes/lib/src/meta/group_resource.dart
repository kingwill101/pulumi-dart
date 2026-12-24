// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GroupResource specifies a Group and a Resource, but does not force a version.  This is useful for identifying concepts during lookup stages without having partially valid types
class const GroupResource({
  required final pulumi.Input<String> group,
  required final pulumi.Input<String> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'group': group, 'resource': resource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
    );
  }
}
