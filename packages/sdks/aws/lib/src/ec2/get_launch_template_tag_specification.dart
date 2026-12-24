// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateTagSpecification({
  required final pulumi.Input<String> resourceType,

  /// Map of tags, each pair of which must exactly match a pair on the desired Launch Template.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceType': resourceType, 'tags': tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
