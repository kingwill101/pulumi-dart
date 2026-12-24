// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicWanBgpFilterProfilesResult({
  required final pulumi.Input<String> createdOn,

  /// Description of the filter profile
  required final pulumi.Input<String> description,

  /// Identifier
  required final pulumi.Input<String> id,

  /// Action to take when a route matches one of the targets in this profile
  /// Available values: "allow", "deny".
  required final pulumi.Input<String> matchAction,
  required final pulumi.Input<String> modifiedOn,

  /// Friendly name for the filter profile
  required final pulumi.Input<String> name,

  /// List of CIDR prefixes. Each entry may carry an optional suffix that specifies which prefix lengths to match relative to the prefix length N: '{X,Y}' matches prefix lengths in the inclusive range [X, Y] where N &lt;= X &lt;= Y &lt;= max (max is 32 for IPv4, 128 for IPv6), '{X}' matches exactly length X (equivalent to {X,X}), '+' is shorthand for {N, max} (the prefix and all more-specific subnets, including at length N itself; valid even when N is the maximum length). Omit the suffix to match the prefix exactly at length N.
  required final pulumi.Input<List<String>> targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'description': description,
      'id': id,
      'matchAction': matchAction,
      'modifiedOn': modifiedOn,
      'name': name,
      'targets': targets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      matchAction: pulumi.decodeInput(map['matchAction'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
