// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMagicWanBgpFilterProfile.
class const GetMagicWanBgpFilterProfileResult({
  /// Identifier
  final String? accountId,
  final String? createdOn,

  /// Description of the filter profile
  final String? description,

  /// Identifier
  final String? id,

  /// Action to take when a route matches one of the targets in this profile
  /// Available values: "allow", "deny".
  final String? matchAction,
  final String? modifiedOn,

  /// Friendly name for the filter profile
  final String? name,

  /// Identifier
  final String? profileId,

  /// List of CIDR prefixes. Each entry may carry an optional suffix that specifies which prefix lengths to match relative to the prefix length N: '{X,Y}' matches prefix lengths in the inclusive range [X, Y] where N &lt;= X &lt;= Y &lt;= max (max is 32 for IPv4, 128 for IPv6), '{X}' matches exactly length X (equivalent to {X,X}), '+' is shorthand for {N, max} (the prefix and all more-specific subnets, including at length N itself; valid even when N is the maximum length). Omit the suffix to match the prefix exactly at length N.
  final List<String>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'description': ?description,
      'id': ?id,
      'matchAction': ?matchAction,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'profileId': ?profileId,
      'targets': ?targets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      matchAction: pulumi.decodeOptional(
        map['matchAction'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileId: pulumi.decodeOptional(map['profileId'], pulumi.decodeString),
      targets: pulumi.decodeOptional(
        map['targets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
