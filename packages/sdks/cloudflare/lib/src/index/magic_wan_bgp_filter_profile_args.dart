// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_magic_wan_bgp_filter_profile_magic_wan_bgp_filter_profile_args_doc}
/// The set of arguments for MagicWanBgpFilterProfile.
/// {@endtemplate}
/// {@macro pulumi_index_magic_wan_bgp_filter_profile_magic_wan_bgp_filter_profile_args_doc}
class const MagicWanBgpFilterProfileArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// Description of the filter profile
  final pulumi.Input<String?>? description,

  /// Action to take when a route matches one of the targets in this profile
  /// Available values: "allow", "deny".
  required final pulumi.Input<String> matchAction,

  /// Friendly name for the filter profile
  required final pulumi.Input<String> name,

  /// List of CIDR prefixes. Each entry may carry an optional suffix that specifies which prefix lengths to match relative to the prefix length N: '{X,Y}' matches prefix lengths in the inclusive range [X, Y] where N &lt;= X &lt;= Y &lt;= max (max is 32 for IPv4, 128 for IPv6), '{X}' matches exactly length X (equivalent to {X,X}), '+' is shorthand for {N, max} (the prefix and all more-specific subnets, including at length N itself; valid even when N is the maximum length). Omit the suffix to match the prefix exactly at length N.
  required final pulumi.Input<List<String>> targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'matchAction': matchAction,
      'name': name,
      'targets': targets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      matchAction: pulumi.decodeInput(map['matchAction'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
