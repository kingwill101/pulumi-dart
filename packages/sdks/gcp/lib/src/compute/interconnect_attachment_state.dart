// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_attachment_l2_forwarding.dart';
import 'interconnect_attachment_params.dart';
import 'interconnect_attachment_private_interconnect_info.dart';

/// Input properties used for looking up and filtering InterconnectAttachment resources.
class const InterconnectAttachmentState({
  /// Whether the VLAN attachment is enabled or disabled.  When using
  /// PARTNER type this will Pre-Activate the interconnect attachment
  final pulumi.Input<bool?>? adminEnabled,

  /// URL of the AttachmentGroup that includes this Attachment.
  final pulumi.Input<String?>? attachmentGroup,

  /// Provisioned bandwidth capacity for the interconnect attachment.
  /// For attachments of type DEDICATED, the user can set the bandwidth.
  /// For attachments of type PARTNER, the Google Partner that is operating the interconnect must set the bandwidth.
  /// Output only for PARTNER type, mutable for PARTNER_PROVIDER and DEDICATED,
  /// Defaults to BPS_10G
  /// Possible values are: `BPS_50M`, `BPS_100M`, `BPS_200M`, `BPS_300M`, `BPS_400M`, `BPS_500M`, `BPS_1G`, `BPS_2G`, `BPS_5G`, `BPS_10G`, `BPS_20G`, `BPS_50G`, `BPS_100G`, `BPS_400G`.
  final pulumi.Input<String?>? bandwidth,

  /// Single IPv4 address + prefix length to be configured on the cloud router interface for this
  /// interconnect attachment. Example: 203.0.113.1/29
  final pulumi.Input<String?>? candidateCloudRouterIpAddress,

  /// Single IPv6 address + prefix length to be configured on the cloud router interface for this
  /// interconnect attachment. Example: 2001:db8::1/125
  final pulumi.Input<String?>? candidateCloudRouterIpv6Address,

  /// Single IPv4 address + prefix length to be configured on the customer router interface for this
  /// interconnect attachment. Example: 203.0.113.2/29
  final pulumi.Input<String?>? candidateCustomerRouterIpAddress,

  /// Single IPv6 address + prefix length to be configured on the customer router interface for this
  /// interconnect attachment. Example: 2001:db8::2/125
  final pulumi.Input<String?>? candidateCustomerRouterIpv6Address,

  /// Up to 16 candidate prefixes that can be used to restrict the allocation
  /// of cloudRouterIpAddress and customerRouterIpAddress for this attachment.
  /// All prefixes must be within link-local address space (169.254.0.0/16)
  /// and must be /29 or shorter (/28, /27, etc). Google will attempt to select
  /// an unused /29 from the supplied candidate prefix(es). The request will
  /// fail if all possible /29s are in use on Google's edge. If not supplied,
  /// Google will randomly select an unused /29 from all of link-local space.
  final pulumi.Input<List<String>?>? candidateSubnets,

  /// IPv4 address + prefix length to be configured on Cloud Router
  /// Interface for this interconnect attachment.
  final pulumi.Input<String?>? cloudRouterIpAddress,

  /// IPv6 address + prefix length to be configured on Cloud Router
  /// Interface for this interconnect attachment.
  final pulumi.Input<String?>? cloudRouterIpv6Address,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// IPv4 address + prefix length to be configured on the customer
  /// router subinterface for this interconnect attachment.
  final pulumi.Input<String?>? customerRouterIpAddress,

  /// IPv6 address + prefix length to be configured on the customer
  /// router subinterface for this interconnect attachment.
  final pulumi.Input<String?>? customerRouterIpv6Address,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// Desired availability domain for the attachment. Only available for type
  /// PARTNER, at creation time. For improved reliability, customers should
  /// configure a pair of attachments with one per availability domain. The
  /// selected availability domain will be provided to the Partner via the
  /// pairing key so that the provisioned circuit will lie in the specified
  /// domain. If not specified, the value will default to AVAILABILITY_DOMAIN_ANY.
  final pulumi.Input<String?>? edgeAvailabilityDomain,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Indicates the user-supplied encryption option of this interconnect
  /// attachment. Can only be specified at attachment creation for PARTNER or
  /// DEDICATED attachments.
  /// * NONE - This is the default value, which means that the VLAN attachment
  /// carries unencrypted traffic. VMs are able to send traffic to, or receive
  /// traffic from, such a VLAN attachment.
  /// * IPSEC - The VLAN attachment carries only encrypted traffic that is
  /// encrypted by an IPsec device, such as an HA VPN gateway or third-party
  /// IPsec VPN. VMs cannot directly send traffic to, or receive traffic from,
  /// such a VLAN attachment. To use HA VPN over Cloud Interconnect, the VLAN
  /// attachment must be created with this option.
  /// Default value is `NONE`.
  /// Possible values are: `NONE`, `IPSEC`.
  final pulumi.Input<String?>? encryption,

  /// Google reference ID, to be used when raising support tickets with
  /// Google or otherwise to debug backend connectivity issues.
  final pulumi.Input<String?>? googleReferenceId,

  /// URL of the underlying Interconnect object that this attachment's
  /// traffic will traverse through. Required if type is DEDICATED, must not
  /// be set if type is PARTNER.
  final pulumi.Input<String?>? interconnect,

  /// URL of addresses that have been reserved for the interconnect attachment,
  /// Used only for interconnect attachment that has the encryption option as
  /// IPSEC.
  /// The addresses must be RFC 1918 IP address ranges. When creating HA VPN
  /// gateway over the interconnect attachment, if the attachment is configured
  /// to use an RFC 1918 IP address, then the VPN gateway's IP address will be
  /// allocated from the IP address range specified here.
  /// For example, if the HA VPN gateway's interface 0 is paired to this
  /// interconnect attachment, then an RFC 1918 IP address for the VPN gateway
  /// interface 0 will be allocated from the IP address specified for this
  /// interconnect attachment.
  /// If this field is not specified for interconnect attachment that has
  /// encryption option as IPSEC, later on when creating HA VPN gateway on this
  /// interconnect attachment, the HA VPN gateway's IP address will be
  /// allocated from regional external IP address pool.
  final pulumi.Input<List<String>?>? ipsecInternalAddresses,

  /// L2 Interconnect Attachment related configuration.
  /// Structure is documented below.
  final pulumi.Input<InterconnectAttachmentL2Forwarding?>? l2Forwarding,

  /// A fingerprint for the labels being applied to this Interconnect, which is essentially a hash
  /// of the labels set used for optimistic locking. The fingerprint is initially generated by
  /// Compute Engine and changes after every request to modify or update labels.
  /// You must always provide an up-to-date fingerprint hash in order to update or change labels,
  /// otherwise the request will fail with error 412 conditionNotMet.
  final pulumi.Input<String?>? labelFingerprint,

  /// Labels for this resource. These can only be added or modified by the setLabels
  /// method. Each label key/value pair must comply with RFC1035. Label values may be empty.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Maximum Transmission Unit (MTU), in bytes, of packets passing through this interconnect attachment.
  /// Valid values are 1440, 1460, 1500, and 8896. If not specified, the value will default to 1440.
  final pulumi.Input<String?>? mtu,

  /// Name of the resource. Provided by the client when the resource is created. The
  /// name must be 1-63 characters long, and comply with RFC1035. Specifically, the
  /// name must be 1-63 characters long and match the regular expression
  /// `a-z?` which means the first character must be a
  /// lowercase letter, and all following characters must be a dash, lowercase
  /// letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// [Output only for type PARTNER. Not present for DEDICATED]. The opaque
  /// identifier of an PARTNER attachment used to initiate provisioning with
  /// a selected partner. Of the form "XXXXX/region/domain"
  final pulumi.Input<String?>? pairingKey,

  /// Additional params passed with the request, but not persisted as part of resource payload
  /// Structure is documented below.
  final pulumi.Input<InterconnectAttachmentParams?>? params,

  /// [Output only for type PARTNER. Not present for DEDICATED]. Optional
  /// BGP ASN for the router that should be supplied by a layer 3 Partner if
  /// they configured BGP on behalf of the customer.
  final pulumi.Input<String?>? partnerAsn,

  /// Information specific to an InterconnectAttachment. This property
  /// is populated if the interconnect that this is attached to is of type DEDICATED.
  /// Structure is documented below.
  final pulumi.Input<List<InterconnectAttachmentPrivateInterconnectInfo>?>?
  privateInterconnectInfos,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Region where the regional interconnect attachment resides.
  final pulumi.Input<String?>? region,

  /// URL of the cloud router to be used for dynamic routing. This router must be in
  /// the same region as this InterconnectAttachment. The InterconnectAttachment will
  /// automatically connect the Interconnect to the network & region within which the
  /// Cloud Router is configured.
  final pulumi.Input<String?>? router,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The stack type for this interconnect attachment to identify whether the IPv6
  /// feature is enabled or not. If not specified, IPV4_ONLY will be used.
  /// This field can be both set at interconnect attachments creation and update
  /// interconnect attachment operations.
  /// Possible values are: `IPV4_IPV6`, `IPV4_ONLY`.
  final pulumi.Input<String?>? stackType,

  /// [Output Only] The current state of this attachment's functionality.
  final pulumi.Input<String?>? state,

  /// Length of the IPv4 subnet mask. Allowed values: 29 (default), 30. The default value is 29,
  /// except for Cross-Cloud Interconnect connections that use an InterconnectRemoteLocation with a
  /// constraints.subnetLengthRange.min equal to 30. For example, connections that use an Azure
  /// remote location fall into this category. In these cases, the default value is 30, and
  /// requesting 29 returns an error. Where both 29 and 30 are allowed, 29 is preferred, because it
  /// gives Google Cloud Support more debugging visibility.
  final pulumi.Input<int?>? subnetLength,

  /// The type of InterconnectAttachment you wish to create. Defaults to
  /// DEDICATED.
  /// Possible values are: `DEDICATED`, `PARTNER`, `PARTNER_PROVIDER`, `L2_DEDICATED`.
  final pulumi.Input<String?>? type,

  /// The IEEE 802.1Q VLAN tag for this attachment, in the range 2-4094. When
  /// using PARTNER type this will be managed upstream.
  final pulumi.Input<int?>? vlanTag8021q,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminEnabled': ?adminEnabled,
      'attachmentGroup': ?attachmentGroup,
      'bandwidth': ?bandwidth,
      'candidateCloudRouterIpAddress': ?candidateCloudRouterIpAddress,
      'candidateCloudRouterIpv6Address': ?candidateCloudRouterIpv6Address,
      'candidateCustomerRouterIpAddress': ?candidateCustomerRouterIpAddress,
      'candidateCustomerRouterIpv6Address': ?candidateCustomerRouterIpv6Address,
      'candidateSubnets': ?candidateSubnets,
      'cloudRouterIpAddress': ?cloudRouterIpAddress,
      'cloudRouterIpv6Address': ?cloudRouterIpv6Address,
      'creationTimestamp': ?creationTimestamp,
      'customerRouterIpAddress': ?customerRouterIpAddress,
      'customerRouterIpv6Address': ?customerRouterIpv6Address,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'edgeAvailabilityDomain': ?edgeAvailabilityDomain,
      'effectiveLabels': ?effectiveLabels,
      'encryption': ?encryption,
      'googleReferenceId': ?googleReferenceId,
      'interconnect': ?interconnect,
      'ipsecInternalAddresses': ?ipsecInternalAddresses,
      'l2Forwarding':
          ?pulumi.Input.mapOptionalInputValue<
            InterconnectAttachmentL2Forwarding,
            Map<String, dynamic>
          >(l2Forwarding, (value) => value.toMap()),
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'mtu': ?mtu,
      'name': ?name,
      'pairingKey': ?pairingKey,
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            InterconnectAttachmentParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'partnerAsn': ?partnerAsn,
      'privateInterconnectInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectAttachmentPrivateInterconnectInfo>,
            List<Map<String, dynamic>>
          >(
            privateInterconnectInfos,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectAttachmentPrivateInterconnectInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'router': ?router,
      'selfLink': ?selfLink,
      'stackType': ?stackType,
      'state': ?state,
      'subnetLength': ?subnetLength,
      'type': ?type,
      'vlanTag8021q': ?vlanTag8021q,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminEnabled: pulumi.decodeOptionalInput(
        map['adminEnabled'],
        pulumi.decodeBool,
      ),
      attachmentGroup: pulumi.decodeOptionalInput(
        map['attachmentGroup'],
        pulumi.decodeString,
      ),
      bandwidth: pulumi.decodeOptionalInput(
        map['bandwidth'],
        pulumi.decodeString,
      ),
      candidateCloudRouterIpAddress: pulumi.decodeOptionalInput(
        map['candidateCloudRouterIpAddress'],
        pulumi.decodeString,
      ),
      candidateCloudRouterIpv6Address: pulumi.decodeOptionalInput(
        map['candidateCloudRouterIpv6Address'],
        pulumi.decodeString,
      ),
      candidateCustomerRouterIpAddress: pulumi.decodeOptionalInput(
        map['candidateCustomerRouterIpAddress'],
        pulumi.decodeString,
      ),
      candidateCustomerRouterIpv6Address: pulumi.decodeOptionalInput(
        map['candidateCustomerRouterIpv6Address'],
        pulumi.decodeString,
      ),
      candidateSubnets: pulumi.decodeOptionalInput(
        map['candidateSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cloudRouterIpAddress: pulumi.decodeOptionalInput(
        map['cloudRouterIpAddress'],
        pulumi.decodeString,
      ),
      cloudRouterIpv6Address: pulumi.decodeOptionalInput(
        map['cloudRouterIpv6Address'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      customerRouterIpAddress: pulumi.decodeOptionalInput(
        map['customerRouterIpAddress'],
        pulumi.decodeString,
      ),
      customerRouterIpv6Address: pulumi.decodeOptionalInput(
        map['customerRouterIpv6Address'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      edgeAvailabilityDomain: pulumi.decodeOptionalInput(
        map['edgeAvailabilityDomain'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryption: pulumi.decodeOptionalInput(
        map['encryption'],
        pulumi.decodeString,
      ),
      googleReferenceId: pulumi.decodeOptionalInput(
        map['googleReferenceId'],
        pulumi.decodeString,
      ),
      interconnect: pulumi.decodeOptionalInput(
        map['interconnect'],
        pulumi.decodeString,
      ),
      ipsecInternalAddresses: pulumi.decodeOptionalInput(
        map['ipsecInternalAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      l2Forwarding: pulumi.decodeOptionalObjectInput(
        map['l2Forwarding'],
        InterconnectAttachmentL2Forwarding.fromMap,
      ),
      labelFingerprint: pulumi.decodeOptionalInput(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mtu: pulumi.decodeOptionalInput(map['mtu'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pairingKey: pulumi.decodeOptionalInput(
        map['pairingKey'],
        pulumi.decodeString,
      ),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        InterconnectAttachmentParams.fromMap,
      ),
      partnerAsn: pulumi.decodeOptionalInput(
        map['partnerAsn'],
        pulumi.decodeString,
      ),
      privateInterconnectInfos: pulumi.decodeOptionalInput(
        map['privateInterconnectInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectAttachmentPrivateInterconnectInfo.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      router: pulumi.decodeOptionalInput(map['router'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      stackType: pulumi.decodeOptionalInput(
        map['stackType'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subnetLength: pulumi.decodeOptionalInput(
        map['subnetLength'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vlanTag8021q: pulumi.decodeOptionalInput(
        map['vlanTag8021q'],
        pulumi.decodeInt,
      ),
    );
  }
}
