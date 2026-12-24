// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata of the data record
class const SCMetadataEntityResponse({
  /// Created Date Time
  final pulumi.Input<String?>? createdTimestamp,

  /// Deleted Date time
  final pulumi.Input<String?>? deletedTimestamp,

  /// Resource name of the record
  final pulumi.Input<String?>? resourceName,

  /// Self lookup url
  final pulumi.Input<String?>? self,

  /// Updated Date time
  final pulumi.Input<String?>? updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTimestamp': ?createdTimestamp,
      'deletedTimestamp': ?deletedTimestamp,
      'resourceName': ?resourceName,
      'self': ?self,
      'updatedTimestamp': ?updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      deletedTimestamp: pulumi.decodeOptionalInput(
        map['deletedTimestamp'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      self: pulumi.decodeOptionalInput(map['self'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeOptionalInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
