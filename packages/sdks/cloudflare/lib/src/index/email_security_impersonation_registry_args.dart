// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_email_security_impersonation_registry_email_security_impersonation_registry_args_doc}
/// The set of arguments for EmailSecurityImpersonationRegistry.
/// {@endtemplate}
/// {@macro pulumi_index_email_security_impersonation_registry_email_security_impersonation_registry_args_doc}
class const EmailSecurityImpersonationRegistryArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Optional note describing the entry.
  final pulumi.Input<String?>? comments,

  /// Identifier of the directory the entry was synced from, when directory-synced.
  final pulumi.Input<int?>? directoryId,

  /// Identifier of the directory node the entry was synced from, when directory-synced.
  final pulumi.Input<int?>? directoryNodeId,

  /// Email address (or pattern) of the protected identity.
  required final pulumi.Input<String> email,

  /// Deprecated. External identifier of the directory node.
  final pulumi.Input<String?>? externalDirectoryNodeId,

  /// Whether `email` is a regular expression instead of a literal address.
  required final pulumi.Input<bool> isEmailRegex,

  /// Display name of the protected identity.
  required final pulumi.Input<String> name,

  /// Source the entry was created from.
  /// Available values: "A1S*INTERNAL", "SNOOPY-CASB*OFFICE*365", "SNOOPY-OFFICE*365", "SNOOPY-GOOGLE_DIRECTORY".
  final pulumi.Input<String?>? provenance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'comments': ?comments,
      'directoryId': ?directoryId,
      'directoryNodeId': ?directoryNodeId,
      'email': email,
      'externalDirectoryNodeId': ?externalDirectoryNodeId,
      'isEmailRegex': isEmailRegex,
      'name': name,
      'provenance': ?provenance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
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
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      externalDirectoryNodeId: pulumi.decodeOptionalInput(
        map['externalDirectoryNodeId'],
        pulumi.decodeString,
      ),
      isEmailRegex: pulumi.decodeInput(map['isEmailRegex'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provenance: pulumi.decodeOptionalInput(
        map['provenance'],
        pulumi.decodeString,
      ),
    );
  }
}
