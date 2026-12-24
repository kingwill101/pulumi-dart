// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Partition Config spec of the topic record
class const TopicsRelatedLinkResponse({
  /// Relationship of the topic
  final pulumi.Input<String?>? related,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'related': ?related};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      related: pulumi.decodeOptionalInput(map['related'], pulumi.decodeString),
    );
  }
}
