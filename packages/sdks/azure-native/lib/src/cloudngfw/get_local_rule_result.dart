// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'category_response.dart';
import 'destination_addr_response.dart';
import 'source_addr_response.dart';
import 'system_data_response.dart';
import 'tag_info_response.dart';

/// Result data returned by getLocalRule.
class GetLocalRuleResult {
  /// rule action
  final String? actionType;

  /// array of rule applications
  final List<String>? applications;

  /// rule comment
  final String? auditComment;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// rule category
  final CategoryResponse? category;

  /// enable or disable decryption
  final String? decryptionRuleType;

  /// rule description
  final String? description;

  /// destination address
  final DestinationAddrResponse? destination;

  /// enable or disable logging
  final String? enableLogging;

  /// etag info
  final String? etag;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// inbound Inspection Certificate
  final String? inboundInspectionCertificate;

  /// The name of the resource
  final String? name;

  /// cidr should not be 'any'
  final String? negateDestination;

  /// cidr should not be 'any'
  final String? negateSource;
  final int? priority;

  /// any, application-default, TCP:number, UDP:number
  final String? protocol;

  /// prot port list
  final List<String>? protocolPortList;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// rule name
  final String? ruleName;

  /// state of this rule
  final String? ruleState;

  /// source address
  final SourceAddrResponse? source;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// tag for rule
  final List<TagInfoResponse>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetLocalRuleResult].
  /// [actionType] rule action
  /// [applications] array of rule applications
  /// [auditComment] rule comment
  /// [azureApiVersion] The Azure API version of the resource.
  /// [category] rule category
  /// [decryptionRuleType] enable or disable decryption
  /// [description] rule description
  /// [destination] destination address
  /// [enableLogging] enable or disable logging
  /// [etag] etag info
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [inboundInspectionCertificate] inbound Inspection Certificate
  /// [name] The name of the resource
  /// [negateDestination] cidr should not be 'any'
  /// [negateSource] cidr should not be 'any'
  /// [priority] Optional.
  /// [protocol] any, application-default, TCP:number, UDP:number
  /// [protocolPortList] prot port list
  /// [provisioningState] Provisioning state of the resource.
  /// [ruleName] rule name
  /// [ruleState] state of this rule
  /// [source] source address
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] tag for rule
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.actionType,
    this.applications,
    this.auditComment,
    this.azureApiVersion,
    this.category,
    this.decryptionRuleType,
    this.description,
    this.destination,
    this.enableLogging,
    this.etag,
    this.id,
    this.inboundInspectionCertificate,
    this.name,
    this.negateDestination,
    this.negateSource,
    this.priority,
    String? protocol,
    this.protocolPortList,
    this.provisioningState,
    this.ruleName,
    this.ruleState,
    this.source,
    this.systemData,
    this.tags,
    this.type,
  }) : protocol = protocol ?? 'application-default';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': ?actionType,
      'applications': ?applications,
      'auditComment': ?auditComment,
      'azureApiVersion': ?azureApiVersion,
      'category': ?category?.toMap(),
      'decryptionRuleType': ?decryptionRuleType,
      'description': ?description,
      'destination': ?destination?.toMap(),
      'enableLogging': ?enableLogging,
      'etag': ?etag,
      'id': ?id,
      'inboundInspectionCertificate': ?inboundInspectionCertificate,
      'name': ?name,
      'negateDestination': ?negateDestination,
      'negateSource': ?negateSource,
      'priority': ?priority,
      'protocol': ?protocol,
      'protocolPortList': ?protocolPortList,
      'provisioningState': ?provisioningState,
      'ruleName': ?ruleName,
      'ruleState': ?ruleState,
      'source': ?source?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?switch (tags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TagInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeOptional(map['actionType'], pulumi.decodeString),
      applications: pulumi.decodeOptional(
        map['applications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      auditComment: pulumi.decodeOptional(
        map['auditComment'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeNullableObject(
        map['category'],
        CategoryResponse.fromMap,
      ),
      decryptionRuleType: pulumi.decodeOptional(
        map['decryptionRuleType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeNullableObject(
        map['destination'],
        DestinationAddrResponse.fromMap,
      ),
      enableLogging: pulumi.decodeOptional(
        map['enableLogging'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inboundInspectionCertificate: pulumi.decodeOptional(
        map['inboundInspectionCertificate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      negateDestination: pulumi.decodeOptional(
        map['negateDestination'],
        pulumi.decodeString,
      ),
      negateSource: pulumi.decodeOptional(
        map['negateSource'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      protocolPortList: pulumi.decodeOptional(
        map['protocolPortList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptional(map['ruleName'], pulumi.decodeString),
      ruleState: pulumi.decodeOptional(map['ruleState'], pulumi.decodeString),
      source: pulumi.decodeNullableObject(
        map['source'],
        SourceAddrResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagInfoResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
