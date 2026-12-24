// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkPolicyDocumentSegmentActionWhenSentTo({
  /// List of strings. The list of segments that the `send-via` `action` uses.
  final pulumi.Input<List<String>?>? segments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'segments': ?segments};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      segments: pulumi.decodeOptionalInput(
        map['segments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
