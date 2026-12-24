// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_response_managedidentities_v1alpha1.dart';

/// Result data returned by getDomain.
class const GetDomainManagedidentitiesV1alpha1Result({
  /// Optional. Configuration for audit logs. True if audit logs are enabled, else false. Default is audit logs disabled.
  final bool? auditLogsEnabled,

  /// Optional. The full names of the Google Compute Engine [networks](/compute/docs/networks-and-firewalls#networks) to which the instance is connected. Network can be added using UpdateDomain later. Domain is only available on network part of authorized_networks. Caller needs to make sure that CIDR subnets do not overlap between networks, else domain creation will fail.
  final List<String>? authorizedNetworks,

  /// The time the instance was created. Synthetic field is populated automatically by CCFE. go/ccfe-synthetic-field-user-guide
  final String? createTime,

  /// Fully-qualified domain name of the exposed domain used by clients to connect to the service. Similar to what would be chosen for an Active Directory that is set up on an internal network.
  final String? fqdn,

  /// Optional. Resource labels to represent user provided metadata
  final Map<String, String>? labels,

  /// Locations where domain needs to be provisioned. regions e.g. us-west1 or us-east4 Service supports up to 4 locations at once. Each location will use a /26 block.
  final List<String>? locations,

  /// Optional. Name of customer-visible admin used to perform Active Directory operations. If not specified `setupadmin` would be used.
  final String? managedIdentitiesAdminName,

  /// Unique name of the domain in this scope including projects and location using the form: `projects/{project_id}/locations/global/domains/{domain_name}`.
  final String? name,

  /// The CIDR range of internal addresses that are reserved for this domain. Reserved networks must be /24 or larger. Ranges must be unique and non-overlapping with existing subnets in [Domain].[authorized_networks].
  final String? reservedIpRange,

  /// The current state of this domain.
  final String? state,

  /// Additional information about the current status of this domain, if available.
  final String? statusMessage,

  /// The current trusts associated with the domain.
  final List<TrustResponseManagedidentitiesV1alpha1>? trusts,

  /// Last update time. Synthetic field is populated automatically by CCFE.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogsEnabled': ?auditLogsEnabled,
      'authorizedNetworks': ?authorizedNetworks,
      'createTime': ?createTime,
      'fqdn': ?fqdn,
      'labels': ?labels,
      'locations': ?locations,
      'managedIdentitiesAdminName': ?managedIdentitiesAdminName,
      'name': ?name,
      'reservedIpRange': ?reservedIpRange,
      'state': ?state,
      'statusMessage': ?statusMessage,
      'trusts': ?switch (trusts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TrustResponseManagedidentitiesV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      managedIdentitiesAdminName: pulumi.decodeOptional(
        map['managedIdentitiesAdminName'],
        pulumi.decodeString,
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
          TrustResponseManagedidentitiesV1alpha1.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
