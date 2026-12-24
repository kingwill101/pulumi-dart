// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_attachments_service_attachment_connected_endpoint.dart';
import 'get_service_attachments_service_attachment_consumer_accept_list.dart';
import 'get_service_attachments_service_attachment_psc_service_attachment_id.dart';
import 'get_service_attachments_service_attachment_tunneling_config.dart';

class const GetServiceAttachmentsServiceAttachment({
  /// An array of the consumer forwarding rules connected to this service
  /// attachment.
  required final pulumi.Input<
    List<GetServiceAttachmentsServiceAttachmentConnectedEndpoint>
  >
  connectedEndpoints,

  /// The connection preference of the service attachment.
  /// Possible values are `ACCEPT_AUTOMATIC` and `ACCEPT_MANUAL`.
  required final pulumi.Input<String> connectionPreference,

  /// An array of projects that are allowed to connect to this service
  /// attachment.
  required final pulumi.Input<
    List<GetServiceAttachmentsServiceAttachmentConsumerAcceptList>
  >
  consumerAcceptLists,

  /// An array of projects that are not allowed to connect to this service
  /// attachment.
  required final pulumi.Input<List<String>> consumerRejectLists,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// An optional description of the service attachment.
  required final pulumi.Input<String> description,

  /// A list of domain names for the service attachment.
  required final pulumi.Input<List<String>> domainNames,

  /// Whether the proxy protocol is enabled on the service attachment.
  required final pulumi.Input<bool> enableProxyProtocol,

  /// The fingerprint of the service attachment.
  required final pulumi.Input<String> fingerprint,

  /// The name of the service attachment.
  required final pulumi.Input<String> name,

  /// The number of NAT IPs allocated per connected endpoint.
  required final pulumi.Input<int> natIpsPerEndpoint,

  /// A list of URLs of subnetworks used for NAT in this service attachment.
  required final pulumi.Input<List<String>> natSubnets,

  /// The project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  required final pulumi.Input<String> project,

  /// The number of consumer spokes that connected Private Service Connect endpoints can be propagated to through Network Connectivity Center.
  /// This limit lets the service producer limit how many propagated Private Service Connect connections can be established to this service attachment from a single consumer.
  ///
  /// If the connection preference of the service attachment is ACCEPT_MANUAL, the limit applies to each project or network that is listed in the consumer accept list.
  /// If the connection preference of the service attachment is ACCEPT_AUTOMATIC, the limit applies to each project that contains a connected endpoint.
  ///
  /// If unspecified, the default propagated connection limit is 250. To explicitly send a zero value, set 'send_propagated_connection_limit_if_zero = true'.
  required final pulumi.Input<int> propagatedConnectionLimit,

  /// An 128-bit global unique ID of the PSC service attachment.
  required final pulumi.Input<
    List<GetServiceAttachmentsServiceAttachmentPscServiceAttachmentId>
  >
  pscServiceAttachmentIds,

  /// This flag determines whether a consumer accept/reject list change can reconcile the statuses of existing ACCEPTED or REJECTED PSC endpoints.
  ///
  /// If false, connection policy update will only affect existing PENDING PSC endpoints. Existing ACCEPTED/REJECTED endpoints will remain untouched regardless how the connection policy is modified .
  /// If true, update will affect both PENDING and ACCEPTED/REJECTED PSC endpoints. For example, an ACCEPTED PSC endpoint will be moved to REJECTED if its project is added to the reject list.
  required final pulumi.Input<bool> reconcileConnections,

  /// The region in which the resource belongs.
  /// If it is not provided, the provider region is used.
  required final pulumi.Input<String> region,

  /// The URI of the service attachment.
  required final pulumi.Input<String> selfLink,

  /// Controls the behavior of propagated_connection_limit.
  /// When false, setting propagatedConnectionLimit to zero causes the provider to use to the API's default value.
  /// When true, the provider will set propagatedConnectionLimit to zero.
  /// Defaults to false.
  required final pulumi.Input<bool> sendPropagatedConnectionLimitIfZero,

  /// The unique identifier number for the resource. This identifier is defined by the server.
  required final pulumi.Input<int> serviceAttachmentId,

  /// NOTE: This field is temporarily non-functional due to an underlying API issue.
  /// Any value provided here will be ignored until the API issue is resolved, expected around 2026-03.
  /// [If true, show NAT IPs of all connected endpoints.]
  required final pulumi.Input<bool> showNatIps,

  /// The URL of the forwarding rule that represents the service identified
  /// by this service attachment.
  required final pulumi.Input<String> targetService,

  /// Tunneling configuration for this service attachment.
  required final pulumi.Input<
    List<GetServiceAttachmentsServiceAttachmentTunnelingConfig>
  >
  tunnelingConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedEndpoints':
          pulumi.Input.mapInputValue<
            List<GetServiceAttachmentsServiceAttachmentConnectedEndpoint>,
            List<Map<String, dynamic>>
          >(
            connectedEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceAttachmentsServiceAttachmentConnectedEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionPreference': connectionPreference,
      'consumerAcceptLists':
          pulumi.Input.mapInputValue<
            List<GetServiceAttachmentsServiceAttachmentConsumerAcceptList>,
            List<Map<String, dynamic>>
          >(
            consumerAcceptLists,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceAttachmentsServiceAttachmentConsumerAcceptList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'consumerRejectLists': consumerRejectLists,
      'deletionPolicy': deletionPolicy,
      'description': description,
      'domainNames': domainNames,
      'enableProxyProtocol': enableProxyProtocol,
      'fingerprint': fingerprint,
      'name': name,
      'natIpsPerEndpoint': natIpsPerEndpoint,
      'natSubnets': natSubnets,
      'project': project,
      'propagatedConnectionLimit': propagatedConnectionLimit,
      'pscServiceAttachmentIds':
          pulumi.Input.mapInputValue<
            List<GetServiceAttachmentsServiceAttachmentPscServiceAttachmentId>,
            List<Map<String, dynamic>>
          >(
            pscServiceAttachmentIds,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceAttachmentsServiceAttachmentPscServiceAttachmentId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reconcileConnections': reconcileConnections,
      'region': region,
      'selfLink': selfLink,
      'sendPropagatedConnectionLimitIfZero':
          sendPropagatedConnectionLimitIfZero,
      'serviceAttachmentId': serviceAttachmentId,
      'showNatIps': showNatIps,
      'targetService': targetService,
      'tunnelingConfigs':
          pulumi.Input.mapInputValue<
            List<GetServiceAttachmentsServiceAttachmentTunnelingConfig>,
            List<Map<String, dynamic>>
          >(
            tunnelingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceAttachmentsServiceAttachmentTunnelingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedEndpoints: pulumi.decodeInput(
        map['connectedEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAttachmentsServiceAttachmentConnectedEndpoint.fromMap,
        ),
      ),
      connectionPreference: pulumi.decodeInput(
        map['connectionPreference'],
        pulumi.decodeString,
      ),
      consumerAcceptLists: pulumi.decodeInput(
        map['consumerAcceptLists'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAttachmentsServiceAttachmentConsumerAcceptList.fromMap,
        ),
      ),
      consumerRejectLists: pulumi.decodeInput(
        map['consumerRejectLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      domainNames: pulumi.decodeInput(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableProxyProtocol: pulumi.decodeInput(
        map['enableProxyProtocol'],
        pulumi.decodeBool,
      ),
      fingerprint: pulumi.decodeInput(map['fingerprint'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      natIpsPerEndpoint: pulumi.decodeInput(
        map['natIpsPerEndpoint'],
        pulumi.decodeInt,
      ),
      natSubnets: pulumi.decodeInput(
        map['natSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      propagatedConnectionLimit: pulumi.decodeInput(
        map['propagatedConnectionLimit'],
        pulumi.decodeInt,
      ),
      pscServiceAttachmentIds: pulumi.decodeInput(
        map['pscServiceAttachmentIds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAttachmentsServiceAttachmentPscServiceAttachmentId.fromMap,
        ),
      ),
      reconcileConnections: pulumi.decodeInput(
        map['reconcileConnections'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      sendPropagatedConnectionLimitIfZero: pulumi.decodeInput(
        map['sendPropagatedConnectionLimitIfZero'],
        pulumi.decodeBool,
      ),
      serviceAttachmentId: pulumi.decodeInput(
        map['serviceAttachmentId'],
        pulumi.decodeInt,
      ),
      showNatIps: pulumi.decodeInput(map['showNatIps'], pulumi.decodeBool),
      targetService: pulumi.decodeInput(
        map['targetService'],
        pulumi.decodeString,
      ),
      tunnelingConfigs: pulumi.decodeInput(
        map['tunnelingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAttachmentsServiceAttachmentTunnelingConfig.fromMap,
        ),
      ),
    );
  }
}
