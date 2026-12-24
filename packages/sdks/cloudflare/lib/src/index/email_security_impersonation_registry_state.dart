// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EmailSecurityImpersonationRegistry resources.
class const EmailSecurityImpersonationRegistryState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Optional note describing the entry.
  final pulumi.Input<String?>? comments,
  final pulumi.Input<String?>? createdAt,

  /// Identifier of the directory the entry was synced from, when directory-synced.
  final pulumi.Input<int?>? directoryId,

  /// Identifier of the directory node the entry was synced from, when directory-synced.
  final pulumi.Input<int?>? directoryNodeId,

  /// Email address (or pattern) of the protected identity.
  final pulumi.Input<String?>? email,

  /// Deprecated. External identifier of the directory node.
  final pulumi.Input<String?>? externalDirectoryNodeId,

  /// Whether `email` is a regular expression instead of a literal address.
  final pulumi.Input<bool?>? isEmailRegex,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  final pulumi.Input<String?>? lastModified,
  final pulumi.Input<String?>? modifiedAt,

  /// Display name of the protected identity.
  final pulumi.Input<String?>? name,

  /// Source the entry was created from.
  /// Available values: "A1S*INTERNAL", "SNOOPY-CASB*OFFICE*365", "SNOOPY-OFFICE*365", "SNOOPY-GOOGLE_DIRECTORY".
  final pulumi.Input<String?>? provenance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comments': ?comments,
      'createdAt': ?createdAt,
      'directoryId': ?directoryId,
      'directoryNodeId': ?directoryNodeId,
      'email': ?email,
      'externalDirectoryNodeId': ?externalDirectoryNodeId,
      'isEmailRegex': ?isEmailRegex,
      'lastModified': ?lastModified,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'provenance': ?provenance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeInt,
      ),
      directoryNodeId: pulumi.decodeOptionalInput(
        map['directoryNodeId'],
        pulumi.decodeInt,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      externalDirectoryNodeId: pulumi.decodeOptionalInput(
        map['externalDirectoryNodeId'],
        pulumi.decodeString,
      ),
      isEmailRegex: pulumi.decodeOptionalInput(
        map['isEmailRegex'],
        pulumi.decodeBool,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provenance: pulumi.decodeOptionalInput(
        map['provenance'],
        pulumi.decodeString,
      ),
    );
  }
}
