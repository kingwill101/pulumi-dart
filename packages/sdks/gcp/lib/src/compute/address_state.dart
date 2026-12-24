// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Address resources.
class const AddressState({
  /// The static external IP address represented by this resource.
  /// The IP address must be inside the specified subnetwork,
  /// if any. Set by the API if undefined.
  final pulumi.Input<String?>? address,

  /// The unique numeric identifier for the resource. This identifier is defined by the server.
  final pulumi.Input<String?>? addressId,

  /// The type of address to reserve.
  /// Note: if you set this argument's value as `INTERNAL` you need to leave the `networkTier` argument unset in that resource block.
  /// Default value is `EXTERNAL`.
  /// Possible values are: `INTERNAL`, `EXTERNAL`.
  final pulumi.Input<String?>? addressType,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Reference to the source of external IPv4/IPv6 addresses, like a PublicDelegatedPrefix(PDP) for BYOIP.
  /// If an IPv4 PDP is used, the PDP must support enhanced IPv4 allocations.
  /// If an IPv6 PDP is used, the PDP must be in EXTERNAL_IPV6_FORWARDING_RULE_CREATION mode.
  /// Use one of the following formats to specify a PDP when reserving an external IPv4 address using BYOIP.
  /// Full resource URL, as in:
  /// * `https://www.googleapis.com/compute/v1/projects/{{projectId}}/regions/{{region}}/publicDelegatedPrefixes/{{pdp-name}}`
  /// Partial URL, as in:
  /// * `projects/{{projectId}}/regions/region/publicDelegatedPrefixes/{{pdp-name}}`
  /// * `regions/{{region}}/publicDelegatedPrefixes/{{pdp-name}}`
  final pulumi.Input<String?>? ipCollection,

  /// The IP Version that will be used by this address. The default value is `IPV4`.
  /// Possible values are: `IPV4`, `IPV6`.
  final pulumi.Input<String?>? ipVersion,

  /// The endpoint type of this address, which should be VM or NETLB. This is
  /// used for deciding which type of endpoint this address can be used after
  /// the external IPv6 address reservation.
  /// Possible values are: `VM`, `NETLB`.
  final pulumi.Input<String?>? ipv6EndpointType,

  /// The fingerprint used for optimistic locking of this resource.  Used
  /// internally during updates.
  final pulumi.Input<String?>? labelFingerprint,

  /// Labels to apply to this address.  A list of key-&gt;value pairs.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the resource. The name must be 1-63 characters long, and
  /// comply with RFC1035. Specifically, the name must be 1-63 characters
  /// long and match the regular expression `a-z?`
  /// which means the first character must be a lowercase letter, and all
  /// following characters must be a dash, lowercase letter, or digit,
  /// except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The URL of the network in which to reserve the address. This field
  /// can only be used with INTERNAL type with the VPC_PEERING and
  /// IPSEC_INTERCONNECT purposes.
  final pulumi.Input<String?>? network,

  /// The networking tier used for configuring this address. If this field is not
  /// specified, it is assumed to be PREMIUM.
  /// This argument should not be used when configuring Internal addresses, because [network tier cannot be set for internal traffic; it's always Premium](https://cloud.google.com/network-tiers/docs/overview).
  /// Possible values are: `PREMIUM`, `STANDARD`.
  final pulumi.Input<String?>? networkTier,

  /// The prefix length if the resource represents an IP range.
  final pulumi.Input<int?>? prefixLength,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The purpose of this resource, which can be one of the following values.
  /// * GCE_ENDPOINT for addresses that are used by VM instances, alias IP
  /// ranges, load balancers, and similar resources.
  /// * SHARED_LOADBALANCER_VIP for an address that can be used by multiple
  /// internal load balancers.
  /// * VPC_PEERING for addresses that are reserved for VPC peer networks.
  /// * IPSEC_INTERCONNECT for addresses created from a private IP range that
  /// are reserved for a VLAN attachment in an HA VPN over Cloud Interconnect
  /// configuration. These addresses are regional resources.
  /// * PRIVATE_SERVICE_CONNECT for a private network address that is used to
  /// configure Private Service Connect. Only global internal addresses can use
  /// this purpose.
  /// * SYSTEM_MANAGED for regional internal IP address that is reserved and
  /// managed internally. It can not be assigned to compute resources such as
  /// VM and internal load balancer.
  /// This should only be set when using an Internal address.
  final pulumi.Input<String?>? purpose,

  /// The Region in which the created address should reside.
  /// If it is not provided, the provider region is used.
  final pulumi.Input<String?>? region,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The URL of the subnetwork in which to reserve the address. If an IP
  /// address is specified, it must be within the subnetwork's IP range.
  /// This field can only be used with INTERNAL type with
  /// GCE_ENDPOINT/DNS_RESOLVER purposes, or with EXTERNAL type IPv6 addresses
  /// when `ipv6EndpointType` is `VM` or `NETLB`.
  final pulumi.Input<String?>? subnetwork,

  /// The URLs of the resources that are using this address.
  final pulumi.Input<List<String>?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'addressId': ?addressId,
      'addressType': ?addressType,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'ipCollection': ?ipCollection,
      'ipVersion': ?ipVersion,
      'ipv6EndpointType': ?ipv6EndpointType,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'name': ?name,
      'network': ?network,
      'networkTier': ?networkTier,
      'prefixLength': ?prefixLength,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'purpose': ?purpose,
      'region': ?region,
      'selfLink': ?selfLink,
      'subnetwork': ?subnetwork,
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      addressId: pulumi.decodeOptionalInput(
        map['addressId'],
        pulumi.decodeString,
      ),
      addressType: pulumi.decodeOptionalInput(
        map['addressType'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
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
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ipCollection: pulumi.decodeOptionalInput(
        map['ipCollection'],
        pulumi.decodeString,
      ),
      ipVersion: pulumi.decodeOptionalInput(
        map['ipVersion'],
        pulumi.decodeString,
      ),
      ipv6EndpointType: pulumi.decodeOptionalInput(
        map['ipv6EndpointType'],
        pulumi.decodeString,
      ),
      labelFingerprint: pulumi.decodeOptionalInput(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkTier: pulumi.decodeOptionalInput(
        map['networkTier'],
        pulumi.decodeString,
      ),
      prefixLength: pulumi.decodeOptionalInput(
        map['prefixLength'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      purpose: pulumi.decodeOptionalInput(map['purpose'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
