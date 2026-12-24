// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiSemanticGovernancePolicyEngineGatewayConfig({
  /// Additional consumer projects permitted to attach their own PSC endpoint
  /// to this gateway's ServiceAttachment. This is the "decoupled" mode, where
  /// the customer creates the PSC endpoint in a project other than this
  /// gateway's network project. Each listed project is VPC-SC enforced: it
  /// must be within the caller's service perimeter. The owning
  /// SemanticGovernancePolicyEngine's own project is always permitted
  /// implicitly and need not be listed. Format: projects/{project} (ID or number).
  final pulumi.Input<List<String>?>? allowedProjects,

  /// (Output)
  /// The fully qualified record name of the A-record the backend writes into
  /// `dnsZoneName` for this gateway. Populated after the gateway reaches
  /// `ACTIVE`; empty until then.
  final pulumi.Input<String?>? dnsRecord,

  /// The name of the private Cloud DNS managed zone in which the backend
  /// creates the DNS record set for this gateway's PSC endpoint. This is the
  /// managed-zone resource name, not a fully-qualified domain name. The zone
  /// must already exist and be attached to the gateway's VPC at provision
  /// time. The name must match `^[a-z0-9.-]{1,63}$`. Must be set together
  /// with `network` and `subnetwork` (all three or none).
  final pulumi.Input<String?>? dnsZoneName,

  /// (Output)
  /// The private IP address of the PSC endpoint. This field is currently
  /// always empty and is slated for deprecation; do not depend on it.
  final pulumi.Input<String?>? ipAddress,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> name,

  /// The URI of the network resource where the gateway's PSC endpoint is
  /// provisioned. Format: projects/{project}/global/networks/{network}.
  /// `network`, `subnetwork`, and `dnsZoneName` must all be set together
  /// or all omitted; setting only some is rejected by the API.
  final pulumi.Input<String?>? network,

  /// (Output)
  /// The self-link or name of the Private Service Connect endpoint forwarding
  /// rule.
  final pulumi.Input<String?>? pscEndpoint,

  /// (Output)
  /// The state of the Gateway configuration. One of: STATE_UNSPECIFIED,
  /// PROVISIONING, ACTIVE, DEPROVISIONING, INACTIVE, FAILED. A `FAILED`
  /// gateway is surfaced here without a provider error; the engine as a
  /// whole may still be `ACTIVE`.
  final pulumi.Input<String?>? state,

  /// The URI of the subnetwork resource where the gateway's PSC endpoint is
  /// provisioned. Format:
  /// projects/{project}/regions/{region}/subnetworks/{subnetwork}. Must be
  /// set together with `network` and `dnsZoneName` (all three or none).
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedProjects': ?allowedProjects,
      'dnsRecord': ?dnsRecord,
      'dnsZoneName': ?dnsZoneName,
      'ipAddress': ?ipAddress,
      'name': name,
      'network': ?network,
      'pscEndpoint': ?pscEndpoint,
      'state': ?state,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedProjects: pulumi.decodeOptionalInput(
        map['allowedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsRecord: pulumi.decodeOptionalInput(
        map['dnsRecord'],
        pulumi.decodeString,
      ),
      dnsZoneName: pulumi.decodeOptionalInput(
        map['dnsZoneName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      pscEndpoint: pulumi.decodeOptionalInput(
        map['pscEndpoint'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
