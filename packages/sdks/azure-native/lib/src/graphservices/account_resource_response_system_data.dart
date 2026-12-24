// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata pertaining to creation and last modification of the resource.
class const AccountResourceResponseSystemData({
  /// The timestamp of resource creation (UTC).
  final pulumi.Input<String?>? createdAt,

  /// The type of identity that created the resource.
  final pulumi.Input<String?>? createdByType,

  /// The timestamp of resource last modification (UTC)
  final pulumi.Input<String?>? lastModifiedAt,

  /// The type of identity that last modified the resource.
  final pulumi.Input<String?>? lastModifiedByType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'createdByType': ?createdByType,
      'lastModifiedAt': ?lastModifiedAt,
      'lastModifiedByType': ?lastModifiedByType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdByType: pulumi.decodeOptionalInput(
        map['createdByType'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeOptionalInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      lastModifiedByType: pulumi.decodeOptionalInput(
        map['lastModifiedByType'],
        pulumi.decodeString,
      ),
    );
  }
}
