// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule to place restrictions on portions of the cache namespace being presented to clients.
class const NfsAccessRuleResponse({
  /// Access allowed by this rule.
  required final pulumi.Input<String> access,

  /// GID value that replaces 0 when rootSquash is true. This will use the value of anonymousUID if not provided.
  final pulumi.Input<String?>? anonymousGID,

  /// UID value that replaces 0 when rootSquash is true. 65534 will be used if not provided.
  final pulumi.Input<String?>? anonymousUID,

  /// Filter applied to the scope for this rule. The filter's format depends on its scope. 'default' scope matches all clients and has no filter value. 'network' scope takes a filter in CIDR format (for example, 10.99.1.0/24). 'host' takes an IP address or fully qualified domain name as filter. If a client does not match any filter rule and there is no default rule, access is denied.
  final pulumi.Input<String?>? filter,

  /// Map root accesses to anonymousUID and anonymousGID.
  final pulumi.Input<bool?>? rootSquash,

  /// Scope for this rule. The scope and filter determine which clients match the rule.
  required final pulumi.Input<String> scope,

  /// For the default policy, allow access to subdirectories under the root export. If this is set to no, clients can only mount the path '/'. If set to yes, clients can mount a deeper path, like '/a/b'.
  final pulumi.Input<bool?>? submountAccess,

  /// Allow SUID semantics.
  final pulumi.Input<bool?>? suid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'anonymousGID': ?anonymousGID,
      'anonymousUID': ?anonymousUID,
      'filter': ?filter,
      'rootSquash': ?rootSquash,
      'scope': scope,
      'submountAccess': ?submountAccess,
      'suid': ?suid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      anonymousGID: pulumi.decodeOptionalInput(
        map['anonymousGID'],
        pulumi.decodeString,
      ),
      anonymousUID: pulumi.decodeOptionalInput(
        map['anonymousUID'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      rootSquash: pulumi.decodeOptionalInput(
        map['rootSquash'],
        pulumi.decodeBool,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      submountAccess: pulumi.decodeOptionalInput(
        map['submountAccess'],
        pulumi.decodeBool,
      ),
      suid: pulumi.decodeOptionalInput(map['suid'], pulumi.decodeBool),
    );
  }
}
