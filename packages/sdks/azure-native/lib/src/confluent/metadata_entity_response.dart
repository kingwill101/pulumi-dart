// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata of the data record
class const MetadataEntityResponse({
  /// Created Date Time
  final pulumi.Input<String?>? createdAt,

  /// Deleted Date time
  final pulumi.Input<String?>? deletedAt,

  /// Resource name of the record
  final pulumi.Input<String?>? resourceName,

  /// Self lookup url
  final pulumi.Input<String?>? self,

  /// Updated Date time
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'resourceName': ?resourceName,
      'self': ?self,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deletedAt: pulumi.decodeOptionalInput(
        map['deletedAt'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      self: pulumi.decodeOptionalInput(map['self'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
