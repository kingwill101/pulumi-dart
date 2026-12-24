// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_impersonation_registry_filter.dart';

/// Result data returned by getEmailSecurityImpersonationRegistry.
class const GetEmailSecurityImpersonationRegistryResult({
  /// Identifier.
  final String? accountId,

  /// Optional note describing the entry.
  final String? comments,
  final String? createdAt,

  /// Identifier of the directory the entry was synced from, when directory-synced.
  final int? directoryId,

  /// Identifier of the directory node the entry was synced from, when directory-synced.
  final int? directoryNodeId,

  /// Email address (or pattern) of the protected identity.
  final String? email,

  /// Deprecated. External identifier of the directory node.
  final String? externalDirectoryNodeId,
  final GetEmailSecurityImpersonationRegistryFilter? filter,

  /// Impersonation registry entry identifier
  final String? id,

  /// Impersonation registry entry identifier
  final String? impersonationRegistryId,

  /// Whether `email` is a regular expression instead of a literal address.
  final bool? isEmailRegex,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  final String? lastModified,
  final String? modifiedAt,

  /// Display name of the protected identity.
  final String? name,

  /// Source the entry was created from.
  /// Available values: "A1S*INTERNAL", "SNOOPY-CASB*OFFICE*365", "SNOOPY-OFFICE*365", "SNOOPY-GOOGLE_DIRECTORY".
  final String? provenance,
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
      'filter': ?filter?.toMap(),
      'id': ?id,
      'impersonationRegistryId': ?impersonationRegistryId,
      'isEmailRegex': ?isEmailRegex,
      'lastModified': ?lastModified,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'provenance': ?provenance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      comments: pulumi.decodeOptional(map['comments'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      directoryId: pulumi.decodeOptional(map['directoryId'], pulumi.decodeInt),
      directoryNodeId: pulumi.decodeOptional(
        map['directoryNodeId'],
        pulumi.decodeInt,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      externalDirectoryNodeId: pulumi.decodeOptional(
        map['externalDirectoryNodeId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetEmailSecurityImpersonationRegistryFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      impersonationRegistryId: pulumi.decodeOptional(
        map['impersonationRegistryId'],
        pulumi.decodeString,
      ),
      isEmailRegex: pulumi.decodeOptional(
        map['isEmailRegex'],
        pulumi.decodeBool,
      ),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provenance: pulumi.decodeOptional(map['provenance'], pulumi.decodeString),
    );
  }
}
