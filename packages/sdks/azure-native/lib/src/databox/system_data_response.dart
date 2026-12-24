// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides details about resource creation and update time
class const SystemDataResponse({
  /// The timestamp of resource creation (UTC)
  required final pulumi.Input<String> createdAt,

  /// A string identifier for the identity that created the resource
  required final pulumi.Input<String> createdBy,

  /// The type of identity that created the resource: user, application, managedIdentity
  required final pulumi.Input<String> createdByType,

  /// The timestamp of resource last modification (UTC)
  required final pulumi.Input<String> lastModifiedAt,

  /// A string identifier for the identity that last modified the resource
  required final pulumi.Input<String> lastModifiedBy,

  /// The type of identity that last modified the resource: user, application, managedIdentity
  required final pulumi.Input<String> lastModifiedByType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'createdBy': createdBy,
      'createdByType': createdByType,
      'lastModifiedAt': lastModifiedAt,
      'lastModifiedBy': lastModifiedBy,
      'lastModifiedByType': lastModifiedByType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      createdByType: pulumi.decodeInput(
        map['createdByType'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      lastModifiedBy: pulumi.decodeInput(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      lastModifiedByType: pulumi.decodeInput(
        map['lastModifiedByType'],
        pulumi.decodeString,
      ),
    );
  }
}
