// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CacheDefaultAccessPolicyAccessRule({
  /// The access level for this rule. Possible values are: `rw`, `ro`, `no`.
  required final pulumi.Input<String> access,

  /// The anonymous GID used when `rootSquashEnabled` is `true`.
  final pulumi.Input<int?>? anonymousGid,

  /// The anonymous UID used when `rootSquashEnabled` is `true`.
  final pulumi.Input<int?>? anonymousUid,

  /// The filter applied to the `scope` for this rule. The filter's format depends on its scope: `default` scope matches all clients and has no filter value; `network` scope takes a CIDR format; `host` takes an IP address or fully qualified domain name. If a client does not match any filter rule and there is no default rule, access is denied.
  final pulumi.Input<String?>? filter,

  /// Whether to enable [root squash](https://docs.microsoft.com/azure/hpc-cache/access-policies#root-squash)?
  final pulumi.Input<bool?>? rootSquashEnabled,

  /// The scope of this rule. The `scope` and (potentially) the `filter` determine which clients match the rule. Possible values are: `default`, `network`, `host`.
  ///
  /// &gt; **Note:** Each `accessRule` should set a unique `scope`.
  required final pulumi.Input<String> scope,

  /// Whether allow access to subdirectories under the root export?
  final pulumi.Input<bool?>? submountAccessEnabled,

  /// Whether [SUID](https://docs.microsoft.com/azure/hpc-cache/access-policies#suid) is allowed?
  final pulumi.Input<bool?>? suidEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'anonymousGid': ?anonymousGid,
      'anonymousUid': ?anonymousUid,
      'filter': ?filter,
      'rootSquashEnabled': ?rootSquashEnabled,
      'scope': scope,
      'submountAccessEnabled': ?submountAccessEnabled,
      'suidEnabled': ?suidEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      anonymousGid: pulumi.decodeOptionalInput(
        map['anonymousGid'],
        pulumi.decodeInt,
      ),
      anonymousUid: pulumi.decodeOptionalInput(
        map['anonymousUid'],
        pulumi.decodeInt,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      rootSquashEnabled: pulumi.decodeOptionalInput(
        map['rootSquashEnabled'],
        pulumi.decodeBool,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      submountAccessEnabled: pulumi.decodeOptionalInput(
        map['submountAccessEnabled'],
        pulumi.decodeBool,
      ),
      suidEnabled: pulumi.decodeOptionalInput(
        map['suidEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
