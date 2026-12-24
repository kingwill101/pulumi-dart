// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Collection of Compute Engine network tags that can be applied to a node's underlying VM instance.
class const NetworkTagsResponse({
  /// List of network tags.
  required final pulumi.Input<List<String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tags': tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
