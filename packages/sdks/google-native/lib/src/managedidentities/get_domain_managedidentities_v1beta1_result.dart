// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_response_managedidentities_v1beta1.dart';

/// Result data returned by getDomain.
class const GetDomainManagedidentitiesV1beta1Result({
  /// Optional. The name of delegated administrator account used to perform Active Directory operations. If not specified, `setupadmin` will be used.
  final String? admin,

  /// Optional. Configuration for audit logs. True if audit logs are enabled, else false. Default is audit logs disabled.
  final bool? auditLogsEnabled,

  /// Optional. The full names of the Google Compute Engine [networks](/compute/docs/networks-and-firewalls#networks) the domain instance is connected to. Networks can be added using UpdateDomain. The domain is only available on networks listed in `authorized_networks`. If CIDR subnets overlap between networks, domain creation will fail.
  final List<String>? authorizedNetworks,

  /// The time the instance was created.
  final String? createTime,

  /// The fully-qualified domain name of the exposed domain used by clients to connect to the service. Similar to what would be chosen for an Active Directory set up on an internal network.
  final String? fqdn,

  /// Optional. Resource labels that can contain user-provided metadata.
  final Map<String, String>? labels,

  /// Locations where domain needs to be provisioned. regions e.g. us-west1 or us-east4 Service supports up to 4 locations at once. Each location will use a /26 block.
  final List<String>? locations,

  /// The unique name of the domain using the form: `projects/{project_id}/locations/global/domains/{domain_name}`.
  final String? name,

  /// The CIDR range of internal addresses that are reserved for this domain. Reserved networks must be /24 or larger. Ranges must be unique and non-overlapping with existing subnets in [Domain].[authorized_networks].
  final String? reservedIpRange,

  /// The current state of this domain.
  final String? state,

  /// Additional information about the current status of this domain, if available.
  final String? statusMessage,

  /// The current trusts associated with the domain.
  final List<TrustResponseManagedidentitiesV1beta1>? trusts,

  /// The last update time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admin': ?admin,
      'auditLogsEnabled': ?auditLogsEnabled,
      'authorizedNetworks': ?authorizedNetworks,
      'createTime': ?createTime,
      'fqdn': ?fqdn,
      'labels': ?labels,
      'locations': ?locations,
      'name': ?name,
      'reservedIpRange': ?reservedIpRange,
      'state': ?state,
      'statusMessage': ?statusMessage,
      'trusts': ?switch (trusts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TrustResponseManagedidentitiesV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admin: pulumi.decodeOptional(map['admin'], pulumi.decodeString),
      auditLogsEnabled: pulumi.decodeOptional(
        map['auditLogsEnabled'],
        pulumi.decodeBool,
      ),
      authorizedNetworks: pulumi.decodeOptional(
        map['authorizedNetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reservedIpRange: pulumi.decodeOptional(
        map['reservedIpRange'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      trusts: pulumi.decodeOptional(
        map['trusts'],
        (value) => pulumi.decodeObjectList(
          value,
          TrustResponseManagedidentitiesV1beta1.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
