// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectAttachmentParams({
  /// Resource manager tags to be bound to the interconnect attachment. Tag keys and values have the
  /// same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id},
  /// and values are in the format tagValues/456.
  ///
  /// &lt;a name="nestedL2Forwarding"&gt;&lt;/a&gt;The `l2Forwarding` block supports:
  final pulumi.Input<Map<String, String>?>? resourceManagerTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceManagerTags': ?resourceManagerTags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceManagerTags: pulumi.decodeOptionalInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
