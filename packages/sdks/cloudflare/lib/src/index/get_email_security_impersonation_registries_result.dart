// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityImpersonationRegistriesResult({
  /// Optional note describing the entry.
  required final pulumi.Input<String> comments,
  required final pulumi.Input<String> createdAt,

  /// Identifier of the directory the entry was synced from, when directory-synced.
  required final pulumi.Input<int> directoryId,

  /// Identifier of the directory node the entry was synced from, when directory-synced.
  required final pulumi.Input<int> directoryNodeId,

  /// Email address (or pattern) of the protected identity.
  required final pulumi.Input<String> email,

  /// Deprecated. External identifier of the directory node.
  required final pulumi.Input<String> externalDirectoryNodeId,

  /// Impersonation registry entry identifier
  required final pulumi.Input<String> id,

  /// Whether `email` is a regular expression instead of a literal address.
  required final pulumi.Input<bool> isEmailRegex,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  required final pulumi.Input<String> lastModified,
  required final pulumi.Input<String> modifiedAt,

  /// Display name of the protected identity.
  required final pulumi.Input<String> name,

  /// Source the entry was created from.
  /// Available values: "A1S*INTERNAL", "SNOOPY-CASB*OFFICE*365", "SNOOPY-OFFICE*365", "SNOOPY-GOOGLE_DIRECTORY".
  required final pulumi.Input<String> provenance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comments': comments,
      'createdAt': createdAt,
      'directoryId': directoryId,
      'directoryNodeId': directoryNodeId,
      'email': email,
      'externalDirectoryNodeId': externalDirectoryNodeId,
      'id': id,
      'isEmailRegex': isEmailRegex,
      'lastModified': lastModified,
      'modifiedAt': modifiedAt,
      'name': name,
      'provenance': provenance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comments: pulumi.decodeInput(map['comments'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeInt),
      directoryNodeId: pulumi.decodeInput(
        map['directoryNodeId'],
        pulumi.decodeInt,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      externalDirectoryNodeId: pulumi.decodeInput(
        map['externalDirectoryNodeId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isEmailRegex: pulumi.decodeInput(map['isEmailRegex'], pulumi.decodeBool),
      lastModified: pulumi.decodeInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provenance: pulumi.decodeInput(map['provenance'], pulumi.decodeString),
    );
  }
}
