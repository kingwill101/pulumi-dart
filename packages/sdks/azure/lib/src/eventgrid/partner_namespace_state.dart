// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_namespace_inbound_ip_rule.dart';

/// Input properties used for looking up and filtering PartnerNamespace resources.
class const PartnerNamespaceState({
  /// The endpoint for the Event Grid Partner Namespace.
  final pulumi.Input<String?>? endpoint,

  /// One or more `inboundIpRule` blocks as defined below.
  final pulumi.Input<List<PartnerNamespaceInboundIpRule>?>? inboundIpRules,

  /// Whether local authentication methods are enabled for the Event Grid Partner Namespace. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// Specifies the Azure Region where the Event Grid Partner Namespace exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Event Grid Partner Namespace. Changing this forces a new Event Grid Partner Namespace to be created.
  final pulumi.Input<String?>? name,

  /// The resource Id of the Event Grid Partner Registration that this namespace is associated with. Changing this forces a new Event Grid Partner Namespace to be created.
  final pulumi.Input<String?>? partnerRegistrationId,

  /// The partner topic routing mode. Possible values are `ChannelNameHeader` and `SourceEventAttribute`. Defaults to `ChannelNameHeader`. Changing this forces a new Event Grid Partner Namespace to be created.
  final pulumi.Input<String?>? partnerTopicRoutingMode,

  /// Whether or not public network access is allowed for this server. Possible values are `Enabled` and `Disabled`. Defaults to `Enabled`.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The name of the Resource Group where the Event Grid Partner Namespace should exist. Changing this forces a new Event Grid Partner Namespace to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Event Grid Partner Namespace.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'inboundIpRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PartnerNamespaceInboundIpRule>,
            List<Map<String, dynamic>>
          >(
            inboundIpRules,
            (value) =>
                pulumi.Input.encodeList<
                  PartnerNamespaceInboundIpRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'name': ?name,
      'partnerRegistrationId': ?partnerRegistrationId,
      'partnerTopicRoutingMode': ?partnerTopicRoutingMode,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      inboundIpRules: pulumi.decodeOptionalInput(
        map['inboundIpRules'],
        (value) => pulumi.decodeObjectList(
          value,
          PartnerNamespaceInboundIpRule.fromMap,
        ),
      ),
      localAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partnerRegistrationId: pulumi.decodeOptionalInput(
        map['partnerRegistrationId'],
        pulumi.decodeString,
      ),
      partnerTopicRoutingMode: pulumi.decodeOptionalInput(
        map['partnerTopicRoutingMode'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
