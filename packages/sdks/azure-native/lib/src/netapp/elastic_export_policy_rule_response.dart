// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Elastic Volume Export Policy Rule
class ElasticExportPolicyRuleResponse {
  /// Client ingress specification for the export policy as list of IPv4 CIDRs, IPv4 host addresses and host names.
  final pulumi.Input<List<String>?>? allowedClients;

  /// Allows clients to access the volume with the NFSv3 protocol. Enable only for NFSv3 type volumes
  final pulumi.Input<String?>? nfsv3;

  /// Allows clients to access the volume with at least NFSv4.1 protocol.
  final pulumi.Input<String?>? nfsv4;

  /// Indicates whether root access to the volume is granted to clients affected by this rule
  final pulumi.Input<String?>? rootAccess;

  /// Controls the priority of the export policy rule. When connecting to the volume the rule with the lowest index that applies to the connecting client is used
  final pulumi.Input<int?>? ruleIndex;

  /// Specifies the Unix file access level for the volume. It encompasses both read-only and read-write permissions. Additionally, NoAccess can be set to block all access to the volume
  final pulumi.Input<String?>? unixAccessRule;

  /// Creates a new [ElasticExportPolicyRuleResponse].
  /// [allowedClients] Client ingress specification for the export policy as list of IPv4 CIDRs, IPv4 host addresses and host names.
  /// [nfsv3] Allows clients to access the volume with the NFSv3 protocol. Enable only for NFSv3 type volumes
  /// [nfsv4] Allows clients to access the volume with at least NFSv4.1 protocol.
  /// [rootAccess] Indicates whether root access to the volume is granted to clients affected by this rule
  /// [ruleIndex] Controls the priority of the export policy rule. When connecting to the volume the rule with the lowest index that applies to the connecting client is used
  /// [unixAccessRule] Specifies the Unix file access level for the volume. It encompasses both read-only and read-write permissions. Additionally, NoAccess can be set to block all access to the volume
  new({
    this.allowedClients,
    pulumi.Input<String?>? nfsv3,
    pulumi.Input<String?>? nfsv4,
    pulumi.Input<String?>? rootAccess,
    this.ruleIndex,
    pulumi.Input<String?>? unixAccessRule,
  }) : nfsv3 = nfsv3 ?? pulumi.Input.fromValue('Disabled'),
       nfsv4 = nfsv4 ?? pulumi.Input.fromValue('Disabled'),
       rootAccess = rootAccess ?? pulumi.Input.fromValue('Disabled'),
       unixAccessRule = unixAccessRule ?? pulumi.Input.fromValue('NoAccess');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClients': ?allowedClients,
      'nfsv3': ?nfsv3,
      'nfsv4': ?nfsv4,
      'rootAccess': ?rootAccess,
      'ruleIndex': ?ruleIndex,
      'unixAccessRule': ?unixAccessRule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedClients: pulumi.decodeOptionalInput(
        map['allowedClients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nfsv3: pulumi.decodeOptionalInput(map['nfsv3'], pulumi.decodeString),
      nfsv4: pulumi.decodeOptionalInput(map['nfsv4'], pulumi.decodeString),
      rootAccess: pulumi.decodeOptionalInput(
        map['rootAccess'],
        pulumi.decodeString,
      ),
      ruleIndex: pulumi.decodeOptionalInput(map['ruleIndex'], pulumi.decodeInt),
      unixAccessRule: pulumi.decodeOptionalInput(
        map['unixAccessRule'],
        pulumi.decodeString,
      ),
    );
  }
}
