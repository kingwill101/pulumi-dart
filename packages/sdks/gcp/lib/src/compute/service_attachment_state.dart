// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_attachment_connected_endpoint.dart';
import 'service_attachment_consumer_accept_list.dart';
import 'service_attachment_psc_service_attachment_id.dart';
import 'service_attachment_tunneling_config.dart';

/// Input properties used for looking up and filtering ServiceAttachment resources.
class const ServiceAttachmentState({
  /// An array of the consumer forwarding rules connected to this service
  /// attachment.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceAttachmentConnectedEndpoint>?>?
  connectedEndpoints,

  /// The connection preference to use for this service attachment. Valid
  /// values include "ACCEPT_AUTOMATIC", "ACCEPT_MANUAL".
  final pulumi.Input<String?>? connectionPreference,

  /// An array of projects that are allowed to connect to this service
  /// attachment.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceAttachmentConsumerAcceptList>?>?
  consumerAcceptLists,

  /// An array of projects that are not allowed to connect to this service
  /// attachment.
  final pulumi.Input<List<String>?>? consumerRejectLists,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// If specified, the domain name will be used during the integration between
  /// the PSC connected endpoints and the Cloud DNS. For example, this is a
  /// valid domain name: "p.mycompany.com.". Current max number of domain names
  /// supported is 1.
  final pulumi.Input<List<String>?>? domainNames,

  /// If true, enable the proxy protocol which is for supplying client TCP/IP
  /// address data in TCP connections that traverse proxies on their way to
  /// destination servers.
  final pulumi.Input<bool?>? enableProxyProtocol,

  /// Fingerprint of this resource. This field is used internally during
  /// updates of this resource.
  final pulumi.Input<String?>? fingerprint,

  /// Name of the resource. The name must be 1-63 characters long, and
  /// comply with RFC1035. Specifically, the name must be 1-63 characters
  /// long and match the regular expression `a-z?`
  /// which means the first character must be a lowercase letter, and all
  /// following characters must be a dash, lowercase letter, or digit,
  /// except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The number of NAT IPs allocated per connected endpoint.
  final pulumi.Input<int?>? natIpsPerEndpoint,

  /// An array of subnets that is provided for NAT in this service attachment.
  final pulumi.Input<List<String>?>? natSubnets,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The number of consumer spokes that connected Private Service Connect endpoints can be propagated to through Network Connectivity Center.
  /// This limit lets the service producer limit how many propagated Private Service Connect connections can be established to this service attachment from a single consumer.
  /// If the connection preference of the service attachment is ACCEPT_MANUAL, the limit applies to each project or network that is listed in the consumer accept list.
  /// If the connection preference of the service attachment is ACCEPT_AUTOMATIC, the limit applies to each project that contains a connected endpoint.
  /// If unspecified, the default propagated connection limit is 250. To explicitly send a zero value, set `sendPropagatedConnectionLimitIfZero = true`.
  final pulumi.Input<int?>? propagatedConnectionLimit,

  /// An 128-bit global unique ID of the PSC service attachment.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceAttachmentPscServiceAttachmentId>?>?
  pscServiceAttachmentIds,

  /// This flag determines whether a consumer accept/reject list change can reconcile the statuses of existing ACCEPTED or REJECTED PSC endpoints.
  /// If false, connection policy update will only affect existing PENDING PSC endpoints. Existing ACCEPTED/REJECTED endpoints will remain untouched regardless how the connection policy is modified .
  /// If true, update will affect both PENDING and ACCEPTED/REJECTED PSC endpoints. For example, an ACCEPTED PSC endpoint will be moved to REJECTED if its project is added to the reject list.
  final pulumi.Input<bool?>? reconcileConnections,

  /// URL of the region where the resource resides.
  final pulumi.Input<String?>? region,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// Controls the behavior of propagated_connection_limit.
  /// When false, setting propagatedConnectionLimit to zero causes the provider to use to the API's default value.
  /// When true, the provider will set propagatedConnectionLimit to zero.
  /// Defaults to false.
  final pulumi.Input<bool?>? sendPropagatedConnectionLimitIfZero,

  /// The unique identifier number for the resource. This identifier is defined by the server.
  final pulumi.Input<int?>? serviceAttachmentId,

  /// NOTE: This field is temporarily non-functional due to an underlying API issue.
  /// Any value provided here will be ignored until the API issue is resolved, expected around 2026-03.
  /// [If true, show NAT IPs of all connected endpoints.]
  final pulumi.Input<bool?>? showNatIps,

  /// The URL of a service serving the endpoint identified by this service attachment.
  final pulumi.Input<String?>? targetService,

  /// (Optional, Beta)
  /// Tunneling configuration for this service attachment.
  /// Structure is documented below.
  final pulumi.Input<ServiceAttachmentTunnelingConfig?>? tunnelingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAttachmentConnectedEndpoint>,
            List<Map<String, dynamic>>
          >(
            connectedEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAttachmentConnectedEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionPreference': ?connectionPreference,
      'consumerAcceptLists':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAttachmentConsumerAcceptList>,
            List<Map<String, dynamic>>
          >(
            consumerAcceptLists,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAttachmentConsumerAcceptList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'consumerRejectLists': ?consumerRejectLists,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'domainNames': ?domainNames,
      'enableProxyProtocol': ?enableProxyProtocol,
      'fingerprint': ?fingerprint,
      'name': ?name,
      'natIpsPerEndpoint': ?natIpsPerEndpoint,
      'natSubnets': ?natSubnets,
      'project': ?project,
      'propagatedConnectionLimit': ?propagatedConnectionLimit,
      'pscServiceAttachmentIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAttachmentPscServiceAttachmentId>,
            List<Map<String, dynamic>>
          >(
            pscServiceAttachmentIds,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAttachmentPscServiceAttachmentId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reconcileConnections': ?reconcileConnections,
      'region': ?region,
      'selfLink': ?selfLink,
      'sendPropagatedConnectionLimitIfZero':
          ?sendPropagatedConnectionLimitIfZero,
      'serviceAttachmentId': ?serviceAttachmentId,
      'showNatIps': ?showNatIps,
      'targetService': ?targetService,
      'tunnelingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAttachmentTunnelingConfig,
            Map<String, dynamic>
          >(tunnelingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedEndpoints: pulumi.decodeOptionalInput(
        map['connectedEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAttachmentConnectedEndpoint.fromMap,
        ),
      ),
      connectionPreference: pulumi.decodeOptionalInput(
        map['connectionPreference'],
        pulumi.decodeString,
      ),
      consumerAcceptLists: pulumi.decodeOptionalInput(
        map['consumerAcceptLists'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAttachmentConsumerAcceptList.fromMap,
        ),
      ),
      consumerRejectLists: pulumi.decodeOptionalInput(
        map['consumerRejectLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainNames: pulumi.decodeOptionalInput(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableProxyProtocol: pulumi.decodeOptionalInput(
        map['enableProxyProtocol'],
        pulumi.decodeBool,
      ),
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      natIpsPerEndpoint: pulumi.decodeOptionalInput(
        map['natIpsPerEndpoint'],
        pulumi.decodeInt,
      ),
      natSubnets: pulumi.decodeOptionalInput(
        map['natSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      propagatedConnectionLimit: pulumi.decodeOptionalInput(
        map['propagatedConnectionLimit'],
        pulumi.decodeInt,
      ),
      pscServiceAttachmentIds: pulumi.decodeOptionalInput(
        map['pscServiceAttachmentIds'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAttachmentPscServiceAttachmentId.fromMap,
        ),
      ),
      reconcileConnections: pulumi.decodeOptionalInput(
        map['reconcileConnections'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      sendPropagatedConnectionLimitIfZero: pulumi.decodeOptionalInput(
        map['sendPropagatedConnectionLimitIfZero'],
        pulumi.decodeBool,
      ),
      serviceAttachmentId: pulumi.decodeOptionalInput(
        map['serviceAttachmentId'],
        pulumi.decodeInt,
      ),
      showNatIps: pulumi.decodeOptionalInput(
        map['showNatIps'],
        pulumi.decodeBool,
      ),
      targetService: pulumi.decodeOptionalInput(
        map['targetService'],
        pulumi.decodeString,
      ),
      tunnelingConfig: pulumi.decodeOptionalObjectInput(
        map['tunnelingConfig'],
        ServiceAttachmentTunnelingConfig.fromMap,
      ),
    );
  }
}
