import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_attachment_compute_beta_args.dart';
import 'interconnect_attachment_configuration_constraints_response_compute_beta.dart';
import 'interconnect_attachment_partner_metadata_response_compute_beta.dart';
import 'interconnect_attachment_private_info_response_compute_beta.dart';

/// Creates an InterconnectAttachment in the specified project using the data included in the request.
class InterconnectAttachmentComputeBeta extends pulumi.CustomResource {
  /// Determines whether this Attachment will carry packets. Not present for PARTNER_PROVIDER.
  late final pulumi.Output<bool> adminEnabled;

  /// Provisioned bandwidth capacity for the interconnect attachment. For attachments of type DEDICATED, the user can set the bandwidth. For attachments of type PARTNER, the Google Partner that is operating the interconnect must set the bandwidth. Output only for PARTNER type, mutable for PARTNER_PROVIDER and DEDICATED, and can take one of the following values: - BPS_50M: 50 Mbit/s - BPS_100M: 100 Mbit/s - BPS_200M: 200 Mbit/s - BPS_300M: 300 Mbit/s - BPS_400M: 400 Mbit/s - BPS_500M: 500 Mbit/s - BPS_1G: 1 Gbit/s - BPS_2G: 2 Gbit/s - BPS_5G: 5 Gbit/s - BPS_10G: 10 Gbit/s - BPS_20G: 20 Gbit/s - BPS_50G: 50 Gbit/s
  late final pulumi.Output<String> bandwidth;

  /// This field is not available.
  late final pulumi.Output<List<String>> candidateIpv6Subnets;

  /// Up to 16 candidate prefixes that can be used to restrict the allocation of cloudRouterIpAddress and customerRouterIpAddress for this attachment. All prefixes must be within link-local address space (169.254.0.0/16) and must be /29 or shorter (/28, /27, etc). Google will attempt to select an unused /29 from the supplied candidate prefix(es). The request will fail if all possible /29s are in use on Google's edge. If not supplied, Google will randomly select an unused /29 from all of link-local space.
  late final pulumi.Output<List<String>> candidateSubnets;

  /// IPv4 address + prefix length to be configured on Cloud Router Interface for this interconnect attachment.
  late final pulumi.Output<String> cloudRouterIpAddress;

  /// IPv6 address + prefix length to be configured on Cloud Router Interface for this interconnect attachment.
  late final pulumi.Output<String> cloudRouterIpv6Address;

  /// This field is not available.
  late final pulumi.Output<String> cloudRouterIpv6InterfaceId;

  /// Constraints for this attachment, if any. The attachment does not work if these constraints are not met.
  late final pulumi.Output<
    InterconnectAttachmentConfigurationConstraintsResponseComputeBeta
  >
  configurationConstraints;

  /// Creation timestamp in RFC3339 text format.
  late final pulumi.Output<String> creationTimestamp;

  /// IPv4 address + prefix length to be configured on the customer router subinterface for this interconnect attachment.
  late final pulumi.Output<String> customerRouterIpAddress;

  /// IPv6 address + prefix length to be configured on the customer router subinterface for this interconnect attachment.
  late final pulumi.Output<String> customerRouterIpv6Address;

  /// This field is not available.
  late final pulumi.Output<String> customerRouterIpv6InterfaceId;

  /// Dataplane version for this InterconnectAttachment. This field is only present for Dataplane version 2 and higher. Absence of this field in the API output indicates that the Dataplane is version 1.
  late final pulumi.Output<int> dataplaneVersion;

  /// An optional description of this resource.
  late final pulumi.Output<String> description;

  /// Desired availability domain for the attachment. Only available for type PARTNER, at creation time, and can take one of the following values: - AVAILABILITY_DOMAIN_ANY - AVAILABILITY_DOMAIN_1 - AVAILABILITY_DOMAIN_2 For improved reliability, customers should configure a pair of attachments, one per availability domain. The selected availability domain will be provided to the Partner via the pairing key, so that the provisioned circuit will lie in the specified domain. If not specified, the value will default to AVAILABILITY_DOMAIN_ANY.
  late final pulumi.Output<String> edgeAvailabilityDomain;

  /// Indicates the user-supplied encryption option of this VLAN attachment (interconnectAttachment). Can only be specified at attachment creation for PARTNER or DEDICATED attachments. Possible values are: - NONE - This is the default value, which means that the VLAN attachment carries unencrypted traffic. VMs are able to send traffic to, or receive traffic from, such a VLAN attachment. - IPSEC - The VLAN attachment carries only encrypted traffic that is encrypted by an IPsec device, such as an HA VPN gateway or third-party IPsec VPN. VMs cannot directly send traffic to, or receive traffic from, such a VLAN attachment. To use *HA VPN over Cloud Interconnect*, the VLAN attachment must be created with this option.
  late final pulumi.Output<String> encryption;

  /// Google reference ID, to be used when raising support tickets with Google or otherwise to debug backend connectivity issues. [Deprecated] This field is not used.
  late final pulumi.Output<String> googleReferenceId;

  /// URL of the underlying Interconnect object that this attachment's traffic will traverse through.
  late final pulumi.Output<String> interconnect;

  /// A list of URLs of addresses that have been reserved for the VLAN attachment. Used only for the VLAN attachment that has the encryption option as IPSEC. The addresses must be regional internal IP address ranges. When creating an HA VPN gateway over the VLAN attachment, if the attachment is configured to use a regional internal IP address, then the VPN gateway's IP address is allocated from the IP address range specified here. For example, if the HA VPN gateway's interface 0 is paired to this VLAN attachment, then a regional internal IP address for the VPN gateway interface 0 will be allocated from the IP address specified for this VLAN attachment. If this field is not specified when creating the VLAN attachment, then later on when creating an HA VPN gateway on this VLAN attachment, the HA VPN gateway's IP address is allocated from the regional external IP address pool.
  late final pulumi.Output<List<String>> ipsecInternalAddresses;

  /// Type of the resource. Always compute#interconnectAttachment for interconnect attachments.
  late final pulumi.Output<String> kind;

  /// A fingerprint for the labels being applied to this InterconnectAttachment, which is essentially a hash of the labels set used for optimistic locking. The fingerprint is initially generated by Compute Engine and changes after every request to modify or update labels. You must always provide an up-to-date fingerprint hash in order to update or change labels, otherwise the request will fail with error 412 conditionNotMet. To see the latest fingerprint, make a get() request to retrieve an InterconnectAttachment.
  late final pulumi.Output<String> labelFingerprint;

  /// Labels for this resource. These can only be added or modified by the setLabels method. Each label key/value pair must comply with RFC1035. Label values may be empty.
  late final pulumi.Output<Map<String, String>> labels;

  /// Maximum Transmission Unit (MTU), in bytes, of packets passing through this interconnect attachment. Only 1440 and 1500 are allowed. If not specified, the value will default to 1440.
  late final pulumi.Output<int> mtu;

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  late final pulumi.Output<String> name;

  /// The current status of whether or not this interconnect attachment is functional, which can take one of the following values: - OS_ACTIVE: The attachment has been turned up and is ready to use. - OS_UNPROVISIONED: The attachment is not ready to use yet, because turnup is not complete.
  late final pulumi.Output<String> operationalStatus;

  /// [Output only for type PARTNER. Input only for PARTNER_PROVIDER. Not present for DEDICATED]. The opaque identifier of a PARTNER attachment used to initiate provisioning with a selected partner. Of the form "XXXXX/region/domain"
  late final pulumi.Output<String> pairingKey;

  /// Optional BGP ASN for the router supplied by a Layer 3 Partner if they configured BGP on behalf of the customer. Output only for PARTNER type, input only for PARTNER_PROVIDER, not available for DEDICATED.
  late final pulumi.Output<String> partnerAsn;

  /// Informational metadata about Partner attachments from Partners to display to customers. Output only for PARTNER type, mutable for PARTNER_PROVIDER, not available for DEDICATED.
  late final pulumi.Output<
    InterconnectAttachmentPartnerMetadataResponseComputeBeta
  >
  partnerMetadata;

  /// Information specific to an InterconnectAttachment. This property is populated if the interconnect that this is attached to is of type DEDICATED.
  late final pulumi.Output<InterconnectAttachmentPrivateInfoResponseComputeBeta>
  privateInterconnectInfo;
  late final pulumi.Output<String> project;
  late final pulumi.Output<String> region;

  /// If the attachment is on a Cross-Cloud Interconnect connection, this field contains the interconnect's remote location service provider. Example values: "Amazon Web Services" "Microsoft Azure". The field is set only for attachments on Cross-Cloud Interconnect connections. Its value is copied from the InterconnectRemoteLocation remoteService field.
  late final pulumi.Output<String> remoteService;

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  late final pulumi.Output<String?> requestId;

  /// URL of the Cloud Router to be used for dynamic routing. This router must be in the same region as this InterconnectAttachment. The InterconnectAttachment will automatically connect the Interconnect to the network & region within which the Cloud Router is configured.
  late final pulumi.Output<String> router;

  /// Reserved for future use.
  late final pulumi.Output<bool> satisfiesPzs;

  /// Server-defined URL for the resource.
  late final pulumi.Output<String> selfLink;

  /// The stack type for this interconnect attachment to identify whether the IPv6 feature is enabled or not. If not specified, IPV4_ONLY will be used. This field can be both set at interconnect attachments creation and update interconnect attachment operations.
  late final pulumi.Output<String> stackType;

  /// The current state of this attachment's functionality. Enum values ACTIVE and UNPROVISIONED are shared by DEDICATED/PRIVATE, PARTNER, and PARTNER_PROVIDER interconnect attachments, while enum values PENDING_PARTNER, PARTNER_REQUEST_RECEIVED, and PENDING_CUSTOMER are used for only PARTNER and PARTNER_PROVIDER interconnect attachments. This state can take one of the following values: - ACTIVE: The attachment has been turned up and is ready to use. - UNPROVISIONED: The attachment is not ready to use yet, because turnup is not complete. - PENDING_PARTNER: A newly-created PARTNER attachment that has not yet been configured on the Partner side. - PARTNER_REQUEST_RECEIVED: A PARTNER attachment is in the process of provisioning after a PARTNER_PROVIDER attachment was created that references it. - PENDING_CUSTOMER: A PARTNER or PARTNER_PROVIDER attachment that is waiting for a customer to activate it. - DEFUNCT: The attachment was deleted externally and is no longer functional. This could be because the associated Interconnect was removed, or because the other side of a Partner attachment was deleted.
  late final pulumi.Output<String> state;

  /// Length of the IPv4 subnet mask. Allowed values: - 29 (default) - 30 The default value is 29, except for Cross-Cloud Interconnect connections that use an InterconnectRemoteLocation with a constraints.subnetLengthRange.min equal to 30. For example, connections that use an Azure remote location fall into this category. In these cases, the default value is 30, and requesting 29 returns an error. Where both 29 and 30 are allowed, 29 is preferred, because it gives Google Cloud Support more debugging visibility.
  late final pulumi.Output<int> subnetLength;

  /// The type of interconnect attachment this is, which can take one of the following values: - DEDICATED: an attachment to a Dedicated Interconnect. - PARTNER: an attachment to a Partner Interconnect, created by the customer. - PARTNER_PROVIDER: an attachment to a Partner Interconnect, created by the partner.
  late final pulumi.Output<String> type;

  /// The IEEE 802.1Q VLAN tag for this attachment, in the range 2-4093. Only specified at creation time.
  late final pulumi.Output<int> vlanTag8021q;

  /// Creates a new [InterconnectAttachmentComputeBeta].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [InterconnectAttachmentComputeBeta]. {@macro pulumi_compute_beta_interconnect_attachment_compute_beta_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  InterconnectAttachmentComputeBeta(
    String name, {
    InterconnectAttachmentComputeBetaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:compute/beta:InterconnectAttachment',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['project', 'region'],
         ).merge(options),
       ) {
    adminEnabled = registerOutput<bool>('adminEnabled');
    bandwidth = registerOutput<String>('bandwidth');
    candidateIpv6Subnets = registerOutput<List<String>>(
      'candidateIpv6Subnets',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    candidateSubnets = registerOutput<List<String>>(
      'candidateSubnets',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    cloudRouterIpAddress = registerOutput<String>('cloudRouterIpAddress');
    cloudRouterIpv6Address = registerOutput<String>('cloudRouterIpv6Address');
    cloudRouterIpv6InterfaceId = registerOutput<String>(
      'cloudRouterIpv6InterfaceId',
    );
    configurationConstraints =
        registerOutput<
          InterconnectAttachmentConfigurationConstraintsResponseComputeBeta
        >(
          'configurationConstraints',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            InterconnectAttachmentConfigurationConstraintsResponseComputeBeta
                .fromMap,
          ),
        );
    creationTimestamp = registerOutput<String>('creationTimestamp');
    customerRouterIpAddress = registerOutput<String>('customerRouterIpAddress');
    customerRouterIpv6Address = registerOutput<String>(
      'customerRouterIpv6Address',
    );
    customerRouterIpv6InterfaceId = registerOutput<String>(
      'customerRouterIpv6InterfaceId',
    );
    dataplaneVersion = registerOutput<int>('dataplaneVersion');
    description = registerOutput<String>('description');
    edgeAvailabilityDomain = registerOutput<String>('edgeAvailabilityDomain');
    encryption = registerOutput<String>('encryption');
    googleReferenceId = registerOutput<String>('googleReferenceId');
    interconnect = registerOutput<String>('interconnect');
    ipsecInternalAddresses = registerOutput<List<String>>(
      'ipsecInternalAddresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    kind = registerOutput<String>('kind');
    labelFingerprint = registerOutput<String>('labelFingerprint');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    mtu = registerOutput<int>('mtu');
    this.name = registerOutput<String>('name');
    operationalStatus = registerOutput<String>('operationalStatus');
    pairingKey = registerOutput<String>('pairingKey');
    partnerAsn = registerOutput<String>('partnerAsn');
    partnerMetadata =
        registerOutput<
          InterconnectAttachmentPartnerMetadataResponseComputeBeta
        >(
          'partnerMetadata',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            InterconnectAttachmentPartnerMetadataResponseComputeBeta.fromMap,
          ),
        );
    privateInterconnectInfo =
        registerOutput<InterconnectAttachmentPrivateInfoResponseComputeBeta>(
          'privateInterconnectInfo',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            InterconnectAttachmentPrivateInfoResponseComputeBeta.fromMap,
          ),
        );
    project = registerOutput<String>('project');
    region = registerOutput<String>('region');
    remoteService = registerOutput<String>('remoteService');
    requestId = registerOutput<String?>('requestId');
    router = registerOutput<String>('router');
    satisfiesPzs = registerOutput<bool>('satisfiesPzs');
    selfLink = registerOutput<String>('selfLink');
    stackType = registerOutput<String>('stackType');
    state = registerOutput<String>('state');
    subnetLength = registerOutput<int>('subnetLength');
    type = registerOutput<String>('type');
    vlanTag8021q = registerOutput<int>('vlanTag8021q');
  }

  /// Creates a typed reference to an existing [InterconnectAttachmentComputeBeta] resource.
  InterconnectAttachmentComputeBeta.reference(String urn)
    : super(
        'google-native:compute/beta:InterconnectAttachment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    adminEnabled = registerOutput<bool>('adminEnabled');
    bandwidth = registerOutput<String>('bandwidth');
    candidateIpv6Subnets = registerOutput<List<String>>(
      'candidateIpv6Subnets',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    candidateSubnets = registerOutput<List<String>>(
      'candidateSubnets',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    cloudRouterIpAddress = registerOutput<String>('cloudRouterIpAddress');
    cloudRouterIpv6Address = registerOutput<String>('cloudRouterIpv6Address');
    cloudRouterIpv6InterfaceId = registerOutput<String>(
      'cloudRouterIpv6InterfaceId',
    );
    configurationConstraints =
        registerOutput<
          InterconnectAttachmentConfigurationConstraintsResponseComputeBeta
        >(
          'configurationConstraints',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            InterconnectAttachmentConfigurationConstraintsResponseComputeBeta
                .fromMap,
          ),
        );
    creationTimestamp = registerOutput<String>('creationTimestamp');
    customerRouterIpAddress = registerOutput<String>('customerRouterIpAddress');
    customerRouterIpv6Address = registerOutput<String>(
      'customerRouterIpv6Address',
    );
    customerRouterIpv6InterfaceId = registerOutput<String>(
      'customerRouterIpv6InterfaceId',
    );
    dataplaneVersion = registerOutput<int>('dataplaneVersion');
    description = registerOutput<String>('description');
    edgeAvailabilityDomain = registerOutput<String>('edgeAvailabilityDomain');
    encryption = registerOutput<String>('encryption');
    googleReferenceId = registerOutput<String>('googleReferenceId');
    interconnect = registerOutput<String>('interconnect');
    ipsecInternalAddresses = registerOutput<List<String>>(
      'ipsecInternalAddresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    kind = registerOutput<String>('kind');
    labelFingerprint = registerOutput<String>('labelFingerprint');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    mtu = registerOutput<int>('mtu');
    name = registerOutput<String>('name');
    operationalStatus = registerOutput<String>('operationalStatus');
    pairingKey = registerOutput<String>('pairingKey');
    partnerAsn = registerOutput<String>('partnerAsn');
    partnerMetadata =
        registerOutput<
          InterconnectAttachmentPartnerMetadataResponseComputeBeta
        >(
          'partnerMetadata',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            InterconnectAttachmentPartnerMetadataResponseComputeBeta.fromMap,
          ),
        );
    privateInterconnectInfo =
        registerOutput<InterconnectAttachmentPrivateInfoResponseComputeBeta>(
          'privateInterconnectInfo',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            InterconnectAttachmentPrivateInfoResponseComputeBeta.fromMap,
          ),
        );
    project = registerOutput<String>('project');
    region = registerOutput<String>('region');
    remoteService = registerOutput<String>('remoteService');
    requestId = registerOutput<String?>('requestId');
    router = registerOutput<String>('router');
    satisfiesPzs = registerOutput<bool>('satisfiesPzs');
    selfLink = registerOutput<String>('selfLink');
    stackType = registerOutput<String>('stackType');
    state = registerOutput<String>('state');
    subnetLength = registerOutput<int>('subnetLength');
    type = registerOutput<String>('type');
    vlanTag8021q = registerOutput<int>('vlanTag8021q');
  }
}
