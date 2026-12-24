// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_application_rule_collection_rule_protocol.dart';

class const FirewallApplicationRuleCollectionRule({
  /// Specifies a description for the rule.
  final pulumi.Input<String?>? description,

  /// A list of FQDN tags. Possible values are `AppServiceEnvironment`, `AzureBackup`, `AzureKubernetesService`, `HDInsight`, `MicrosoftActiveProtectionService`, `WindowsDiagnostics`, `WindowsUpdate` and `WindowsVirtualDesktop`.
  final pulumi.Input<List<String>?>? fqdnTags,

  /// Specifies the name of the rule.
  required final pulumi.Input<String> name,

  /// One or more `protocol` blocks as defined below.
  final pulumi.Input<List<FirewallApplicationRuleCollectionRuleProtocol>?>?
  protocols,

  /// A list of source IP addresses and/or IP ranges.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// A list of source IP Group IDs for the rule.
  ///
  /// &gt; **Note:** At least one of `sourceAddresses` and `sourceIpGroups` must be specified for a rule.
  final pulumi.Input<List<String>?>? sourceIpGroups,

  /// A list of FQDNs.
  final pulumi.Input<List<String>?>? targetFqdns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'fqdnTags': ?fqdnTags,
      'name': name,
      'protocols':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallApplicationRuleCollectionRuleProtocol>,
            List<Map<String, dynamic>>
          >(
            protocols,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallApplicationRuleCollectionRuleProtocol,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceAddresses': ?sourceAddresses,
      'sourceIpGroups': ?sourceIpGroups,
      'targetFqdns': ?targetFqdns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fqdnTags: pulumi.decodeOptionalInput(
        map['fqdnTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallApplicationRuleCollectionRuleProtocol.fromMap,
        ),
      ),
      sourceAddresses: pulumi.decodeOptionalInput(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceIpGroups: pulumi.decodeOptionalInput(
        map['sourceIpGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetFqdns: pulumi.decodeOptionalInput(
        map['targetFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
