// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedidentities_v1alpha1_domain_managedidentities_v1alpha1_args_doc}
/// The set of arguments for Domain.
/// {@endtemplate}
/// {@macro pulumi_managedidentities_v1alpha1_domain_managedidentities_v1alpha1_args_doc}
class const DomainManagedidentitiesV1alpha1Args({
  /// Optional. Configuration for audit logs. True if audit logs are enabled, else false. Default is audit logs disabled.
  final pulumi.Input<bool?>? auditLogsEnabled,

  /// Optional. The full names of the Google Compute Engine [networks](/compute/docs/networks-and-firewalls#networks) to which the instance is connected. Network can be added using UpdateDomain later. Domain is only available on network part of authorized_networks. Caller needs to make sure that CIDR subnets do not overlap between networks, else domain creation will fail.
  final pulumi.Input<List<String>?>? authorizedNetworks,

  /// The fully qualified domain name. e.g. mydomain.myorganization.com, with the following restrictions: * Must contain only lowercase letters, numbers, periods and hyphens. * Must start with a letter. * Must contain between 2-64 characters. * Must end with a number or a letter. * Must not start with period. * Must be unique within the project. * First segment length (mydomain form example above) shouldn't exceed 15 chars. * The last segment cannot be fully numeric.
  final pulumi.Input<String?>? domainName,

  /// Optional. Resource labels to represent user provided metadata
  final pulumi.Input<Map<String, String>?>? labels,

  /// Locations where domain needs to be provisioned. regions e.g. us-west1 or us-east4 Service supports up to 4 locations at once. Each location will use a /26 block.
  required final pulumi.Input<List<String>> locations,

  /// Optional. Name of customer-visible admin used to perform Active Directory operations. If not specified `setupadmin` would be used.
  final pulumi.Input<String?>? managedIdentitiesAdminName,
  final pulumi.Input<String?>? project,

  /// The CIDR range of internal addresses that are reserved for this domain. Reserved networks must be /24 or larger. Ranges must be unique and non-overlapping with existing subnets in [Domain].[authorized_networks].
  required final pulumi.Input<String> reservedIpRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogsEnabled': ?auditLogsEnabled,
      'authorizedNetworks': ?authorizedNetworks,
      'domainName': ?domainName,
      'labels': ?labels,
      'locations': locations,
      'managedIdentitiesAdminName': ?managedIdentitiesAdminName,
      'project': ?project,
      'reservedIpRange': reservedIpRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogsEnabled: pulumi.decodeOptionalInput(
        map['auditLogsEnabled'],
        pulumi.decodeBool,
      ),
      authorizedNetworks: pulumi.decodeOptionalInput(
        map['authorizedNetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      managedIdentitiesAdminName: pulumi.decodeOptionalInput(
        map['managedIdentitiesAdminName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reservedIpRange: pulumi.decodeInput(
        map['reservedIpRange'],
        pulumi.decodeString,
      ),
    );
  }
}
