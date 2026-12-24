// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationExtensionModelResponseSystemData({
  /// Gets or sets the timestamp of resource creation (UTC).
  final pulumi.Input<String?>? createdAt,

  /// Gets or sets identity that created the resource.
  final pulumi.Input<String?>? createdBy,

  /// Gets or sets the type of identity that created the resource: user, application,
  /// managedIdentity.
  final pulumi.Input<String?>? createdByType,

  /// Gets or sets the timestamp of resource last modification (UTC).
  final pulumi.Input<String?>? lastModifiedAt,

  /// Gets or sets the identity that last modified the resource.
  final pulumi.Input<String?>? lastModifiedBy,

  /// Gets or sets the type of identity that last modified the resource: user, application,
  /// managedIdentity.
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
