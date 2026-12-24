// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_attachment_connected_endpoint.dart';
import 'get_service_attachment_consumer_accept_list.dart';
import 'get_service_attachment_psc_service_attachment_id.dart';
import 'get_service_attachment_tunneling_config.dart';

/// Result data returned by getServiceAttachment.
class const GetServiceAttachmentResult({
  final List<GetServiceAttachmentConnectedEndpoint>? connectedEndpoints,
  final String? connectionPreference,
  final List<GetServiceAttachmentConsumerAcceptList>? consumerAcceptLists,
  final List<String>? consumerRejectLists,
  final String? deletionPolicy,
  final String? description,
  final List<String>? domainNames,
  final bool? enableProxyProtocol,
  final String? fingerprint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final int? natIpsPerEndpoint,
  final List<String>? natSubnets,
  final String? project,
  final int? propagatedConnectionLimit,
  final List<GetServiceAttachmentPscServiceAttachmentId>?
  pscServiceAttachmentIds,
  final bool? reconcileConnections,
  final String? region,
  final String? selfLink,
  final bool? sendPropagatedConnectionLimitIfZero,
  final int? serviceAttachmentId,
  final bool? showNatIps,
  final String? targetService,
  final List<GetServiceAttachmentTunnelingConfig>? tunnelingConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedEndpoints': ?switch (connectedEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceAttachmentConnectedEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectionPreference': ?connectionPreference,
      'consumerAcceptLists': ?switch (consumerAcceptLists) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceAttachmentConsumerAcceptList,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'consumerRejectLists': ?consumerRejectLists,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'domainNames': ?domainNames,
      'enableProxyProtocol': ?enableProxyProtocol,
      'fingerprint': ?fingerprint,
      'id': ?id,
      'name': ?name,
      'natIpsPerEndpoint': ?natIpsPerEndpoint,
      'natSubnets': ?natSubnets,
      'project': ?project,
      'propagatedConnectionLimit': ?propagatedConnectionLimit,
      'pscServiceAttachmentIds': ?switch (pscServiceAttachmentIds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceAttachmentPscServiceAttachmentId,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'reconcileConnections': ?reconcileConnections,
      'region': ?region,
      'selfLink': ?selfLink,
      'sendPropagatedConnectionLimitIfZero':
          ?sendPropagatedConnectionLimitIfZero,
      'serviceAttachmentId': ?serviceAttachmentId,
      'showNatIps': ?showNatIps,
      'targetService': ?targetService,
      'tunnelingConfigs': ?switch (tunnelingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceAttachmentTunnelingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedEndpoints: pulumi.decodeOptional(
        map['connectedEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAttachmentConnectedEndpoint.fromMap,
        ),
      ),
      connectionPreference: pulumi.decodeOptional(
        map['connectionPreference'],
        pulumi.decodeString,
      ),
      consumerAcceptLists: pulumi.decodeOptional(
        map['consumerAcceptLists'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAttachmentConsumerAcceptList.fromMap,
        ),
      ),
      consumerRejectLists: pulumi.decodeOptional(
        map['consumerRejectLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      domainNames: pulumi.decodeOptional(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableProxyProtocol: pulumi.decodeOptional(
        map['enableProxyProtocol'],
        pulumi.decodeBool,
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      natIpsPerEndpoint: pulumi.decodeOptional(
        map['natIpsPerEndpoint'],
        pulumi.decodeInt,
      ),
      natSubnets: pulumi.decodeOptional(
        map['natSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      propagatedConnectionLimit: pulumi.decodeOptional(
        map['propagatedConnectionLimit'],
        pulumi.decodeInt,
      ),
      pscServiceAttachmentIds: pulumi.decodeOptional(
        map['pscServiceAttachmentIds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAttachmentPscServiceAttachmentId.fromMap,
        ),
      ),
      reconcileConnections: pulumi.decodeOptional(
        map['reconcileConnections'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      sendPropagatedConnectionLimitIfZero: pulumi.decodeOptional(
        map['sendPropagatedConnectionLimitIfZero'],
        pulumi.decodeBool,
      ),
      serviceAttachmentId: pulumi.decodeOptional(
        map['serviceAttachmentId'],
        pulumi.decodeInt,
      ),
      showNatIps: pulumi.decodeOptional(map['showNatIps'], pulumi.decodeBool),
      targetService: pulumi.decodeOptional(
        map['targetService'],
        pulumi.decodeString,
      ),
      tunnelingConfigs: pulumi.decodeOptional(
        map['tunnelingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAttachmentTunnelingConfig.fromMap,
        ),
      ),
    );
  }
}
