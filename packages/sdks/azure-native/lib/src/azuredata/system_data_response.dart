// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Read only system data
class const SystemDataResponse({
  /// The timestamp of resource creation (UTC)
  final pulumi.Input<String?>? createdAt,

  /// An identifier for the identity that created the resource
  final pulumi.Input<String?>? createdBy,

  /// The type of identity that created the resource
  final pulumi.Input<String?>? createdByType,

  /// The timestamp of resource last modification (UTC)
  final pulumi.Input<String?>? lastModifiedAt,

  /// An identifier for the identity that last modified the resource
  final pulumi.Input<String?>? lastModifiedBy,

  /// The type of identity that last modified the resource
  final pulumi.Input<String?>? lastModifiedByType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'createdByType': ?createdByType,
      'lastModifiedAt': ?lastModifiedAt,
      'lastModifiedBy': ?lastModifiedBy,
      'lastModifiedByType': ?lastModifiedByType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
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
      lastModifiedBy: pulumi.decodeOptionalInput(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      lastModifiedByType: pulumi.decodeOptionalInput(
        map['lastModifiedByType'],
        pulumi.decodeString,
      ),
    );
  }
}
