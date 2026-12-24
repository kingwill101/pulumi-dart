// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_rulestack_rule_category.dart';
import 'local_rulestack_rule_destination.dart';
import 'local_rulestack_rule_source.dart';

/// {@template pulumi_paloalto_local_rulestack_rule_local_rulestack_rule_args_doc}
/// The set of arguments for LocalRulestackRule.
/// {@endtemplate}
/// {@macro pulumi_paloalto_local_rulestack_rule_local_rulestack_rule_args_doc}
class const LocalRulestackRuleArgs({
  /// The action to take on the rule being triggered. Possible values are `Allow`, `DenyResetBoth`, `DenyResetServer` and `DenySilent`.
  required final pulumi.Input<String> action,

  /// Specifies a list of Applications.
  required final pulumi.Input<List<String>> applications,

  /// The comment for Audit purposes.
  final pulumi.Input<String?>? auditComment,

  /// A `category` block as defined below.
  final pulumi.Input<LocalRulestackRuleCategory?>? category,

  /// The type of Decryption to perform on the rule. Possible values include `SSLInboundInspection`, `SSLOutboundInspection`, and `None`. Defaults to `None`.
  final pulumi.Input<String?>? decryptionRuleType,

  /// The description for the rule.
  final pulumi.Input<String?>? description,

  /// One or more `destination` blocks as defined below.
  required final pulumi.Input<LocalRulestackRuleDestination> destination,

  /// Should this Rule be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The ID of the certificate for inbound inspection. Only valid when `decryptionRuleType` is set to `SSLInboundInspection`.
  final pulumi.Input<String?>? inspectionCertificateId,

  /// Should Logging be enabled? Defaults to `false`.
  final pulumi.Input<bool?>? loggingEnabled,

  /// The name which should be used for this Palo Alto Local Rulestack Rule.
  final pulumi.Input<String?>? name,

  /// Should the inverse of the Destination configuration be used. Defaults to `false`.
  final pulumi.Input<bool?>? negateDestination,

  /// Should the inverse of the Source configuration be used. Defaults to `false`.
  final pulumi.Input<bool?>? negateSource,

  /// The Priority of this rule. Rules are executed in numerical order. Possible values are between 1 and 1000000. Changing this forces a new Palo Alto Local Rulestack Rule to be created.
  ///
  /// &gt; **Note:** This is the primary identifier of a rule, as such it is not possible to change the Priority of a rule once created.
  required final pulumi.Input<int> priority,

  /// The Protocol and port to use in the form `[protocol]:[portNumber]` e.g. `TCP:8080` or `UDP:53`. Conflicts with `protocolPorts`.
  ///
  /// &gt; **Note:** In 4.0 or later versions, the default of `protocol` will no longer be set by provider, exactly one of `protocol` and `protocolPorts` must be specified. You need to explicitly specify `protocol="application-default"` to keep the the current default of the `protocol`.
  final pulumi.Input<String?>? protocol,

  /// Specifies a list of Protocol:Port entries. E.g. `[ "TCP:80", "UDP:5431" ]`. Conflicts with `protocol`.
  final pulumi.Input<List<String>?>? protocolPorts,

  /// The ID of the Local Rulestack in which to create this Rule. Changing this forces a new Palo Alto Local Rulestack Rule to be created.
  required final pulumi.Input<String> rulestackId,

  /// One or more `source` blocks as defined below.
  required final pulumi.Input<LocalRulestackRuleSource> source,

  /// A mapping of tags which should be assigned to the Palo Alto Local Rulestack Rule.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'applications': applications,
      'auditComment': ?auditComment,
      'category':
          ?pulumi.Input.mapOptionalInputValue<
            LocalRulestackRuleCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
      'decryptionRuleType': ?decryptionRuleType,
      'description': ?description,
      'destination':
          pulumi.Input.mapInputValue<
            LocalRulestackRuleDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'enabled': ?enabled,
      'inspectionCertificateId': ?inspectionCertificateId,
      'loggingEnabled': ?loggingEnabled,
      'name': ?name,
      'negateDestination': ?negateDestination,
      'negateSource': ?negateSource,
      'priority': priority,
      'protocol': ?protocol,
      'protocolPorts': ?protocolPorts,
      'rulestackId': rulestackId,
      'source':
          pulumi.Input.mapInputValue<
            LocalRulestackRuleSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      applications: pulumi.decodeInput(
        map['applications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      auditComment: pulumi.decodeOptionalInput(
        map['auditComment'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeOptionalObjectInput(
        map['category'],
        LocalRulestackRuleCategory.fromMap,
      ),
      decryptionRuleType: pulumi.decodeOptionalInput(
        map['decryptionRuleType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        LocalRulestackRuleDestination.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      inspectionCertificateId: pulumi.decodeOptionalInput(
        map['inspectionCertificateId'],
        pulumi.decodeString,
      ),
      loggingEnabled: pulumi.decodeOptionalInput(
        map['loggingEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      negateDestination: pulumi.decodeOptionalInput(
        map['negateDestination'],
        pulumi.decodeBool,
      ),
      negateSource: pulumi.decodeOptionalInput(
        map['negateSource'],
        pulumi.decodeBool,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      protocolPorts: pulumi.decodeOptionalInput(
        map['protocolPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rulestackId: pulumi.decodeInput(map['rulestackId'], pulumi.decodeString),
      source: pulumi.decodeObjectInput(
        map['source'],
        LocalRulestackRuleSource.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
