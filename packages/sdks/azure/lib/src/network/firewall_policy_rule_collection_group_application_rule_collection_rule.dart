// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_rule_collection_group_application_rule_collection_rule_http_header.dart';
import 'firewall_policy_rule_collection_group_application_rule_collection_rule_protocol.dart';

class const FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRule({
  final pulumi.Input<String?>? description,
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// Specifies a list of destination FQDN tags.
  final pulumi.Input<List<String>?>? destinationFqdnTags,
  final pulumi.Input<List<String>?>? destinationFqdns,

  /// Specifies a list of destination URLs for which policy should hold. Needs Premium SKU for Firewall Policy. Conflicts with `destinationFqdns`.
  final pulumi.Input<List<String>?>? destinationUrls,

  /// Specifies a list of HTTP/HTTPS headers to insert. One or more `httpHeaders` blocks as defined below.
  final pulumi.Input<
    List<
      FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRuleHttpHeader
    >?
  >?
  httpHeaders,

  /// The name which should be used for this Firewall Policy Rule Collection Group. Changing this forces a new Firewall Policy Rule Collection Group to be created.
  required final pulumi.Input<String> name,
  final pulumi.Input<
    List<
      FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRuleProtocol
    >?
  >?
  protocols,
  final pulumi.Input<List<String>?>? sourceAddresses,
  final pulumi.Input<List<String>?>? sourceIpGroups,

  /// Boolean specifying if TLS shall be terminated (true) or not (false). Must be `true` when using `destinationUrls`. Needs Premium SKU for Firewall Policy.
  final pulumi.Input<bool?>? terminateTls,

  /// Specifies a list of web categories to which access is denied or allowed depending on the value of `action` above. Needs Premium SKU for Firewall Policy.
  final pulumi.Input<List<String>?>? webCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationAddresses': ?destinationAddresses,
      'destinationFqdnTags': ?destinationFqdnTags,
      'destinationFqdns': ?destinationFqdns,
      'destinationUrls': ?destinationUrls,
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRuleHttpHeader
            >,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRuleHttpHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'protocols':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRuleProtocol
            >,
            List<Map<String, dynamic>>
          >(
            protocols,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRuleProtocol,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceAddresses': ?sourceAddresses,
      'sourceIpGroups': ?sourceIpGroups,
      'terminateTls': ?terminateTls,
      'webCategories': ?webCategories,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationAddresses: pulumi.decodeOptionalInput(
        map['destinationAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationFqdnTags: pulumi.decodeOptionalInput(
        map['destinationFqdnTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationFqdns: pulumi.decodeOptionalInput(
        map['destinationFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationUrls: pulumi.decodeOptionalInput(
        map['destinationUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRuleHttpHeader
              .fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleCollectionGroupApplicationRuleCollectionRuleProtocol
              .fromMap,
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
      terminateTls: pulumi.decodeOptionalInput(
        map['terminateTls'],
        pulumi.decodeBool,
      ),
      webCategories: pulumi.decodeOptionalInput(
        map['webCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
