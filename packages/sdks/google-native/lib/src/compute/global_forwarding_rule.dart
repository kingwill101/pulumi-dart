import 'package:pulumi/pulumi.dart' as pulumi;

import 'forwarding_rule_service_directory_registration_response.dart';
import 'global_forwarding_rule_args.dart';
import 'metadata_filter_response.dart';

/// Creates a GlobalForwardingRule resource in the specified project using the data included in the request.
class GlobalForwardingRule extends pulumi.CustomResource {
  /// The ports, portRange, and allPorts fields are mutually exclusive. Only packets addressed to ports in the specified range will be forwarded to the backends configured with this forwarding rule. The allPorts field has the following limitations: - It requires that the forwarding rule IPProtocol be TCP, UDP, SCTP, or L3_DEFAULT. - It's applicable only to the following products: internal passthrough Network Load Balancers, backend service-based external passthrough Network Load Balancers, and internal and external protocol forwarding. - Set this field to true to allow packets addressed to any port or packets lacking destination port information (for example, UDP fragments after the first fragment) to be forwarded to the backends configured with this forwarding rule. The L3_DEFAULT protocol requires allPorts be set to true.
  late final pulumi.Output<bool> allPorts;

  /// This field is used along with the backend_service field for internal load balancing or with the target field for internal TargetInstance. If set to true, clients can access the Internal TCP/UDP Load Balancer, Internal HTTP(S) and TCP Proxy Load Balancer from all regions. If false, only allows access from the local region the load balancer is located at. Note that for INTERNAL_MANAGED forwarding rules, this field cannot be changed after the forwarding rule is created.
  late final pulumi.Output<bool> allowGlobalAccess;

  /// This is used in PSC consumer ForwardingRule to control whether the PSC endpoint can be accessed from another region.
  late final pulumi.Output<bool> allowPscGlobalAccess;

  /// This is used in PSC consumer ForwardingRule to control whether the producer is allowed to inject packets into the consumer's network. If set to true, the target service attachment must have tunneling enabled and TunnelingConfig.RoutingMode set to PACKET_INJECTION Non-PSC forwarding rules should not use this field.
  late final pulumi.Output<bool> allowPscPacketInjection;

  /// Identifies the backend service to which the forwarding rule sends traffic. Required for Internal TCP/UDP Load Balancing and Network Load Balancing; must be omitted for all other load balancer types.
  late final pulumi.Output<String> backendService;

  /// The URL for the corresponding base Forwarding Rule. By base Forwarding Rule, we mean the Forwarding Rule that has the same IP address, protocol, and port settings with the current Forwarding Rule, but without sourceIPRanges specified. Always empty if the current Forwarding Rule does not have sourceIPRanges specified.
  late final pulumi.Output<String> baseForwardingRule;

  /// Creation timestamp in RFC3339 text format.
  late final pulumi.Output<String> creationTimestamp;

  /// An optional description of this resource. Provide this property when you create the resource.
  late final pulumi.Output<String> description;

  /// Fingerprint of this resource. A hash of the contents stored in this object. This field is used in optimistic locking. This field will be ignored when inserting a ForwardingRule. Include the fingerprint in patch request to ensure that you do not overwrite changes that were applied from another concurrent request. To see the latest fingerprint, make a get() request to retrieve a ForwardingRule.
  late final pulumi.Output<String> fingerprint;

  /// IP address for which this forwarding rule accepts traffic. When a client sends traffic to this IP address, the forwarding rule directs the traffic to the referenced target or backendService. While creating a forwarding rule, specifying an IPAddress is required under the following circumstances: - When the target is set to targetGrpcProxy and validateForProxyless is set to true, the IPAddress should be set to 0.0.0.0. - When the target is a Private Service Connect Google APIs bundle, you must specify an IPAddress. Otherwise, you can optionally specify an IP address that references an existing static (reserved) IP address resource. When omitted, Google Cloud assigns an ephemeral IP address. Use one of the following formats to specify an IP address while creating a forwarding rule: * IP address number, as in `100.1.2.3` * IPv6 address range, as in `2600:1234::/96` * Full resource URL, as in https://www.googleapis.com/compute/v1/projects/ project_id/regions/region/addresses/address-name * Partial URL or by name, as in: - projects/project_id/regions/region/addresses/address-name - regions/region/addresses/address-name - global/addresses/address-name - address-name The forwarding rule's target or backendService, and in most cases, also the loadBalancingScheme, determine the type of IP address that you can use. For detailed information, see [IP address specifications](https://cloud.google.com/load-balancing/docs/forwarding-rule-concepts#ip_address_specifications). When reading an IPAddress, the API always returns the IP address number.
  late final pulumi.Output<String> ipAddress;

  /// Resource reference of a PublicDelegatedPrefix. The PDP must be a sub-PDP in EXTERNAL_IPV6_FORWARDING_RULE_CREATION mode. Use one of the following formats to specify a sub-PDP when creating an IPv6 NetLB forwarding rule using BYOIP: Full resource URL, as in https://www.googleapis.com/compute/v1/projects/project_id/regions/region /publicDelegatedPrefixes/sub-pdp-name Partial URL, as in: - projects/project_id/regions/region/publicDelegatedPrefixes/sub-pdp-name - regions/region/publicDelegatedPrefixes/sub-pdp-name
  late final pulumi.Output<String> ipCollection;

  /// The IP protocol to which this rule applies. For protocol forwarding, valid options are TCP, UDP, ESP, AH, SCTP, ICMP and L3_DEFAULT. The valid IP protocols are different for different load balancing products as described in [Load balancing features](https://cloud.google.com/load-balancing/docs/features#protocols_from_the_load_balancer_to_the_backends).
  late final pulumi.Output<String> ipProtocol;

  /// The IP Version that will be used by this forwarding rule. Valid options are IPV4 or IPV6.
  late final pulumi.Output<String> ipVersion;

  /// Indicates whether or not this load balancer can be used as a collector for packet mirroring. To prevent mirroring loops, instances behind this load balancer will not have their traffic mirrored even if a PacketMirroring rule applies to them. This can only be set to true for load balancers that have their loadBalancingScheme set to INTERNAL.
  late final pulumi.Output<bool> isMirroringCollector;

  /// Type of the resource. Always compute#forwardingRule for Forwarding Rule resources.
  late final pulumi.Output<String> kind;

  /// A fingerprint for the labels being applied to this resource, which is essentially a hash of the labels set used for optimistic locking. The fingerprint is initially generated by Compute Engine and changes after every request to modify or update labels. You must always provide an up-to-date fingerprint hash in order to update or change labels, otherwise the request will fail with error 412 conditionNotMet. To see the latest fingerprint, make a get() request to retrieve a ForwardingRule.
  late final pulumi.Output<String> labelFingerprint;

  /// Labels for this resource. These can only be added or modified by the setLabels method. Each label key/value pair must comply with RFC1035. Label values may be empty.
  late final pulumi.Output<Map<String, String>> labels;

  /// Specifies the forwarding rule type. For more information about forwarding rules, refer to Forwarding rule concepts.
  late final pulumi.Output<String> loadBalancingScheme;

  /// Opaque filter criteria used by load balancer to restrict routing configuration to a limited set of xDS compliant clients. In their xDS requests to load balancer, xDS clients present node metadata. When there is a match, the relevant configuration is made available to those proxies. Otherwise, all the resources (e.g. TargetHttpProxy, UrlMap) referenced by the ForwardingRule are not visible to those proxies. For each metadataFilter in this list, if its filterMatchCriteria is set to MATCH_ANY, at least one of the filterLabels must match the corresponding label provided in the metadata. If its filterMatchCriteria is set to MATCH_ALL, then all of its filterLabels must match with corresponding labels provided in the metadata. If multiple metadataFilters are specified, all of them need to be satisfied in order to be considered a match. metadataFilters specified here will be applifed before those specified in the UrlMap that this ForwardingRule references. metadataFilters only applies to Loadbalancers that have their loadBalancingScheme set to INTERNAL_SELF_MANAGED.
  late final pulumi.Output<List<MetadataFilterResponse>> metadataFilters;

  /// Name of the resource; provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash. For Private Service Connect forwarding rules that forward traffic to Google APIs, the forwarding rule name must be a 1-20 characters string with lowercase letters and numbers and must start with a letter.
  late final pulumi.Output<String> name;

  /// This field is not used for global external load balancing. For Internal TCP/UDP Load Balancing, this field identifies the network that the load balanced IP should belong to for this Forwarding Rule. If the subnetwork is specified, the network of the subnetwork will be used. If neither subnetwork nor this field is specified, the default network will be used. For Private Service Connect forwarding rules that forward traffic to Google APIs, a network must be provided.
  late final pulumi.Output<String> network;

  /// This signifies the networking tier used for configuring this load balancer and can only take the following values: PREMIUM, STANDARD. For regional ForwardingRule, the valid values are PREMIUM and STANDARD. For GlobalForwardingRule, the valid value is PREMIUM. If this field is not specified, it is assumed to be PREMIUM. If IPAddress is specified, this value must be equal to the networkTier of the Address.
  late final pulumi.Output<String> networkTier;

  /// This is used in PSC consumer ForwardingRule to control whether it should try to auto-generate a DNS zone or not. Non-PSC forwarding rules do not use this field. Once set, this field is not mutable.
  late final pulumi.Output<bool> noAutomateDnsZone;

  /// The ports, portRange, and allPorts fields are mutually exclusive. Only packets addressed to ports in the specified range will be forwarded to the backends configured with this forwarding rule. The portRange field has the following limitations: - It requires that the forwarding rule IPProtocol be TCP, UDP, or SCTP, and - It's applicable only to the following products: external passthrough Network Load Balancers, internal and external proxy Network Load Balancers, internal and external Application Load Balancers, external protocol forwarding, and Classic VPN. - Some products have restrictions on what ports can be used. See port specifications for details. For external forwarding rules, two or more forwarding rules cannot use the same [IPAddress, IPProtocol] pair, and cannot have overlapping portRanges. For internal forwarding rules within the same VPC network, two or more forwarding rules cannot use the same [IPAddress, IPProtocol] pair, and cannot have overlapping portRanges. @pattern: \\d+(?:-\\d+)?
  late final pulumi.Output<String> portRange;

  /// The ports, portRange, and allPorts fields are mutually exclusive. Only packets addressed to ports in the specified range will be forwarded to the backends configured with this forwarding rule. The ports field has the following limitations: - It requires that the forwarding rule IPProtocol be TCP, UDP, or SCTP, and - It's applicable only to the following products: internal passthrough Network Load Balancers, backend service-based external passthrough Network Load Balancers, and internal protocol forwarding. - You can specify a list of up to five ports by number, separated by commas. The ports can be contiguous or discontiguous. For external forwarding rules, two or more forwarding rules cannot use the same [IPAddress, IPProtocol] pair if they share at least one port number. For internal forwarding rules within the same VPC network, two or more forwarding rules cannot use the same [IPAddress, IPProtocol] pair if they share at least one port number. @pattern: \\d+(?:-\\d+)?
  late final pulumi.Output<List<String>> ports;
  late final pulumi.Output<String> project;

  /// The PSC connection id of the PSC Forwarding Rule.
  late final pulumi.Output<String> pscConnectionId;
  late final pulumi.Output<String> pscConnectionStatus;

  /// URL of the region where the regional forwarding rule resides. This field is not applicable to global forwarding rules. You must specify this field as part of the HTTP request URL. It is not settable as a field in the request body.
  late final pulumi.Output<String> region;

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  late final pulumi.Output<String?> requestId;

  /// Server-defined URL for the resource.
  late final pulumi.Output<String> selfLink;

  /// Server-defined URL for this resource with the resource id.
  late final pulumi.Output<String> selfLinkWithId;

  /// Service Directory resources to register this forwarding rule with. Currently, only supports a single Service Directory resource.
  late final pulumi.Output<
    List<ForwardingRuleServiceDirectoryRegistrationResponse>
  >
  serviceDirectoryRegistrations;

  /// An optional prefix to the service name for this Forwarding Rule. If specified, the prefix is the first label of the fully qualified service name. The label must be 1-63 characters long, and comply with RFC1035. Specifically, the label must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash. This field is only used for internal load balancing.
  late final pulumi.Output<String> serviceLabel;

  /// The internal fully qualified service name for this Forwarding Rule. This field is only used for internal load balancing.
  late final pulumi.Output<String> serviceName;

  /// If not empty, this Forwarding Rule will only forward the traffic when the source IP address matches one of the IP addresses or CIDR ranges set here. Note that a Forwarding Rule can only have up to 64 source IP ranges, and this field can only be used with a regional Forwarding Rule whose scheme is EXTERNAL. Each source_ip_range entry should be either an IP address (for example, 1.2.3.4) or a CIDR range (for example, 1.2.3.0/24).
  late final pulumi.Output<List<String>> sourceIpRanges;

  /// This field identifies the subnetwork that the load balanced IP should belong to for this Forwarding Rule, used in internal load balancing and network load balancing with IPv6. If the network specified is in auto subnet mode, this field is optional. However, a subnetwork must be specified if the network is in custom subnet mode or when creating external forwarding rule with IPv6.
  late final pulumi.Output<String> subnetwork;

  /// The URL of the target resource to receive the matched traffic. For regional forwarding rules, this target must be in the same region as the forwarding rule. For global forwarding rules, this target must be a global load balancing resource. The forwarded traffic must be of a type appropriate to the target object. - For load balancers, see the "Target" column in [Port specifications](https://cloud.google.com/load-balancing/docs/forwarding-rule-concepts#ip_address_specifications). - For Private Service Connect forwarding rules that forward traffic to Google APIs, provide the name of a supported Google API bundle: - vpc-sc - APIs that support VPC Service Controls. - all-apis - All supported Google APIs. - For Private Service Connect forwarding rules that forward traffic to managed services, the target must be a service attachment. The target is not mutable once set as a service attachment.
  late final pulumi.Output<String> target;

  /// Creates a new [GlobalForwardingRule].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [GlobalForwardingRule]. {@macro pulumi_compute_alpha_global_forwarding_rule_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  GlobalForwardingRule(
    String name, {
    GlobalForwardingRuleArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:compute/alpha:GlobalForwardingRule',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['project'],
         ).merge(options),
       ) {
    allPorts = registerOutput<bool>('allPorts');
    allowGlobalAccess = registerOutput<bool>('allowGlobalAccess');
    allowPscGlobalAccess = registerOutput<bool>('allowPscGlobalAccess');
    allowPscPacketInjection = registerOutput<bool>('allowPscPacketInjection');
    backendService = registerOutput<String>('backendService');
    baseForwardingRule = registerOutput<String>('baseForwardingRule');
    creationTimestamp = registerOutput<String>('creationTimestamp');
    description = registerOutput<String>('description');
    fingerprint = registerOutput<String>('fingerprint');
    ipAddress = registerOutput<String>('ipAddress');
    ipCollection = registerOutput<String>('ipCollection');
    ipProtocol = registerOutput<String>('ipProtocol');
    ipVersion = registerOutput<String>('ipVersion');
    isMirroringCollector = registerOutput<bool>('isMirroringCollector');
    kind = registerOutput<String>('kind');
    labelFingerprint = registerOutput<String>('labelFingerprint');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    loadBalancingScheme = registerOutput<String>('loadBalancingScheme');
    metadataFilters = registerOutput<List<MetadataFilterResponse>>(
      'metadataFilters',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, MetadataFilterResponse.fromMap),
      ),
    );
    this.name = registerOutput<String>('name');
    network = registerOutput<String>('network');
    networkTier = registerOutput<String>('networkTier');
    noAutomateDnsZone = registerOutput<bool>('noAutomateDnsZone');
    portRange = registerOutput<String>('portRange');
    ports = registerOutput<List<String>>(
      'ports',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    project = registerOutput<String>('project');
    pscConnectionId = registerOutput<String>('pscConnectionId');
    pscConnectionStatus = registerOutput<String>('pscConnectionStatus');
    region = registerOutput<String>('region');
    requestId = registerOutput<String?>('requestId');
    selfLink = registerOutput<String>('selfLink');
    selfLinkWithId = registerOutput<String>('selfLinkWithId');
    serviceDirectoryRegistrations =
        registerOutput<
          List<ForwardingRuleServiceDirectoryRegistrationResponse>
        >(
          'serviceDirectoryRegistrations',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ForwardingRuleServiceDirectoryRegistrationResponse.fromMap,
            ),
          ),
        );
    serviceLabel = registerOutput<String>('serviceLabel');
    serviceName = registerOutput<String>('serviceName');
    sourceIpRanges = registerOutput<List<String>>(
      'sourceIpRanges',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    subnetwork = registerOutput<String>('subnetwork');
    target = registerOutput<String>('target');
  }

  /// Creates a typed reference to an existing [GlobalForwardingRule] resource.
  GlobalForwardingRule.reference(String urn)
    : super(
        'google-native:compute/alpha:GlobalForwardingRule',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    allPorts = registerOutput<bool>('allPorts');
    allowGlobalAccess = registerOutput<bool>('allowGlobalAccess');
    allowPscGlobalAccess = registerOutput<bool>('allowPscGlobalAccess');
    allowPscPacketInjection = registerOutput<bool>('allowPscPacketInjection');
    backendService = registerOutput<String>('backendService');
    baseForwardingRule = registerOutput<String>('baseForwardingRule');
    creationTimestamp = registerOutput<String>('creationTimestamp');
    description = registerOutput<String>('description');
    fingerprint = registerOutput<String>('fingerprint');
    ipAddress = registerOutput<String>('ipAddress');
    ipCollection = registerOutput<String>('ipCollection');
    ipProtocol = registerOutput<String>('ipProtocol');
    ipVersion = registerOutput<String>('ipVersion');
    isMirroringCollector = registerOutput<bool>('isMirroringCollector');
    kind = registerOutput<String>('kind');
    labelFingerprint = registerOutput<String>('labelFingerprint');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    loadBalancingScheme = registerOutput<String>('loadBalancingScheme');
    metadataFilters = registerOutput<List<MetadataFilterResponse>>(
      'metadataFilters',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, MetadataFilterResponse.fromMap),
      ),
    );
    name = registerOutput<String>('name');
    network = registerOutput<String>('network');
    networkTier = registerOutput<String>('networkTier');
    noAutomateDnsZone = registerOutput<bool>('noAutomateDnsZone');
    portRange = registerOutput<String>('portRange');
    ports = registerOutput<List<String>>(
      'ports',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    project = registerOutput<String>('project');
    pscConnectionId = registerOutput<String>('pscConnectionId');
    pscConnectionStatus = registerOutput<String>('pscConnectionStatus');
    region = registerOutput<String>('region');
    requestId = registerOutput<String?>('requestId');
    selfLink = registerOutput<String>('selfLink');
    selfLinkWithId = registerOutput<String>('selfLinkWithId');
    serviceDirectoryRegistrations =
        registerOutput<
          List<ForwardingRuleServiceDirectoryRegistrationResponse>
        >(
          'serviceDirectoryRegistrations',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              ForwardingRuleServiceDirectoryRegistrationResponse.fromMap,
            ),
          ),
        );
    serviceLabel = registerOutput<String>('serviceLabel');
    serviceName = registerOutput<String>('serviceName');
    sourceIpRanges = registerOutput<List<String>>(
      'sourceIpRanges',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    subnetwork = registerOutput<String>('subnetwork');
    target = registerOutput<String>('target');
  }
}
