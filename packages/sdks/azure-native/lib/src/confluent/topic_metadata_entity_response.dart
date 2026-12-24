// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata of the data record
class const TopicMetadataEntityResponse({
  /// Resource name of the record
  final pulumi.Input<String?>? resourceName,

  /// Self lookup url
  final pulumi.Input<String?>? self,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceName': ?resourceName, 'self': ?self};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      self: pulumi.decodeOptionalInput(map['self'], pulumi.decodeString),
    );
  }
}
