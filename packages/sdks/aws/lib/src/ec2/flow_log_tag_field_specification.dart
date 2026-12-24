// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowLogTagFieldSpecification({
  /// Resource type to associate the tag keys with. Valid values: `instance`, `network-interface`, `auto-scaling-group`.
  required final pulumi.Input<String> resourceType,

  /// Ordered list of tag keys, on resources of `resourceType`, to display in Flow Log records. The position of each key determines which field it populates in `logFormat` (e.g., the first `instance` tag key populates `$${instance-tag}` and the second populates `$${instance-tag-2}`).
  required final pulumi.Input<List<String>> tagKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceType': resourceType, 'tagKeys': tagKeys};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      tagKeys: pulumi.decodeInput(
        map['tagKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
