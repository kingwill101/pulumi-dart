// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'category.dart';
import 'destination_addr.dart';
import 'source_addr.dart';
import 'tag_info.dart';

/// {@template pulumi_cloudngfw_local_rule_args_doc}
/// The set of arguments for LocalRule.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_local_rule_args_doc}
class LocalRuleArgs {
  /// rule action
  final pulumi.Input<dynamic>? actionType;

  /// array of rule applications
  final pulumi.Input<List<String>?>? applications;

  /// rule comment
  final pulumi.Input<String?>? auditComment;

  /// rule category
  final pulumi.Input<Category?>? category;

  /// enable or disable decryption
  final pulumi.Input<dynamic>? decryptionRuleType;

  /// rule description
  final pulumi.Input<String?>? description;

  /// destination address
  final pulumi.Input<DestinationAddr?>? destination;

  /// enable or disable logging
  final pulumi.Input<dynamic>? enableLogging;

  /// inbound Inspection Certificate
  final pulumi.Input<String?>? inboundInspectionCertificate;

  /// LocalRulestack resource name
  final pulumi.Input<String> localRulestackName;

  /// cidr should not be 'any'
  final pulumi.Input<dynamic>? negateDestination;

  /// cidr should not be 'any'
  final pulumi.Input<dynamic>? negateSource;

  /// Local Rule priority
  final pulumi.Input<String?>? priority;

  /// any, application-default, TCP:number, UDP:number
  final pulumi.Input<String?>? protocol;

  /// prot port list
  final pulumi.Input<List<String>?>? protocolPortList;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// rule name
  final pulumi.Input<String> ruleName;

  /// state of this rule
  final pulumi.Input<dynamic>? ruleState;

  /// source address
  final pulumi.Input<SourceAddr?>? source;

  /// tag for rule
  final pulumi.Input<List<TagInfo>?>? tags;

  /// Creates a new [LocalRuleArgs].
  /// [actionType] rule action
  /// [applications] array of rule applications
  /// [auditComment] rule comment
  /// [category] rule category
  /// [decryptionRuleType] enable or disable decryption
  /// [description] rule description
  /// [destination] destination address
  /// [enableLogging] enable or disable logging
  /// [inboundInspectionCertificate] inbound Inspection Certificate
  /// [localRulestackName] LocalRulestack resource name
  /// [negateDestination] cidr should not be 'any'
  /// [negateSource] cidr should not be 'any'
  /// [priority] Local Rule priority
  /// [protocol] any, application-default, TCP:number, UDP:number
  /// [protocolPortList] prot port list
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [ruleName] rule name
  /// [ruleState] state of this rule
  /// [source] source address
  /// [tags] tag for rule
  new({
    this.actionType,
    this.applications,
    this.auditComment,
    this.category,
    this.decryptionRuleType,
    this.description,
    this.destination,
    this.enableLogging,
    this.inboundInspectionCertificate,
    required this.localRulestackName,
    this.negateDestination,
    this.negateSource,
    this.priority,
    pulumi.Input<String?>? protocol,
    this.protocolPortList,
    required this.resourceGroupName,
    required this.ruleName,
    this.ruleState,
    this.source,
    this.tags,
  }) : protocol = protocol ?? pulumi.Input.fromValue('application-default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': ?actionType,
      'applications': ?applications,
      'auditComment': ?auditComment,
      'category':
          ?pulumi.Input.mapOptionalInputValue<Category, Map<String, dynamic>>(
            category,
            (value) => value.toMap(),
          ),
      'decryptionRuleType': ?decryptionRuleType,
      'description': ?description,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            DestinationAddr,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'enableLogging': ?enableLogging,
      'inboundInspectionCertificate': ?inboundInspectionCertificate,
      'localRulestackName': localRulestackName,
      'negateDestination': ?negateDestination,
      'negateSource': ?negateSource,
      'priority': ?priority,
      'protocol': ?protocol,
      'protocolPortList': ?protocolPortList,
      'resourceGroupName': resourceGroupName,
      'ruleName': ruleName,
      'ruleState': ?ruleState,
      'source':
          ?pulumi.Input.mapOptionalInputValue<SourceAddr, Map<String, dynamic>>(
            source,
            (value) => value.toMap(),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagInfo>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<TagInfo, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeOptionalInput(
        map['actionType'],
        (value) => value,
      ),
      applications: pulumi.decodeOptionalInput(
        map['applications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      auditComment: pulumi.decodeOptionalInput(
        map['auditComment'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeOptionalObjectInput(
        map['category'],
        Category.fromMap,
      ),
      decryptionRuleType: pulumi.decodeOptionalInput(
        map['decryptionRuleType'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        DestinationAddr.fromMap,
      ),
      enableLogging: pulumi.decodeOptionalInput(
        map['enableLogging'],
        (value) => value,
      ),
      inboundInspectionCertificate: pulumi.decodeOptionalInput(
        map['inboundInspectionCertificate'],
        pulumi.decodeString,
      ),
      localRulestackName: pulumi.decodeInput(
        map['localRulestackName'],
        pulumi.decodeString,
      ),
      negateDestination: pulumi.decodeOptionalInput(
        map['negateDestination'],
        (value) => value,
      ),
      negateSource: pulumi.decodeOptionalInput(
        map['negateSource'],
        (value) => value,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      protocolPortList: pulumi.decodeOptionalInput(
        map['protocolPortList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      ruleState: pulumi.decodeOptionalInput(map['ruleState'], (value) => value),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        SourceAddr.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagInfo.fromMap),
      ),
    );
  }
}
