// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_partner_namespace_inbound_ip_rule.dart';

/// Result data returned by getPartnerNamespace.
class const GetPartnerNamespaceResult({
  /// The endpoint for the Event Grid Partner Namespace.
  final String? endpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// One or more `inboundIpRule` blocks as defined below.
  final List<GetPartnerNamespaceInboundIpRule>? inboundIpRules,

  /// Whether local authentication methods are enabled for the Event Grid Partner Namespace.
  final bool? localAuthenticationEnabled,

  /// The Azure Region where the Event Grid Partner Namespace exists.
  final String? location,
  final String? name,

  /// The resource Id of the partner registration associated with this Event Grid Partner Namespace.
  final String? partnerRegistrationId,

  /// The partner topic routing mode.
  final String? partnerTopicRoutingMode,

  /// Whether or not public network access is allowed for this server.
  final String? publicNetworkAccess,
  final String? resourceGroupName,

  /// A mapping of tags which are assigned to the Event Grid Partner Namespace.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'id': ?id,
      'inboundIpRules': ?switch (inboundIpRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPartnerNamespaceInboundIpRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inboundIpRules: pulumi.decodeOptional(
        map['inboundIpRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPartnerNamespaceInboundIpRule.fromMap,
        ),
      ),
      localAuthenticationEnabled: pulumi.decodeOptional(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerRegistrationId: pulumi.decodeOptional(
        map['partnerRegistrationId'],
        pulumi.decodeString,
      ),
      partnerTopicRoutingMode: pulumi.decodeOptional(
        map['partnerTopicRoutingMode'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
