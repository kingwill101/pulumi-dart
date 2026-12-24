// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedidentities_v1_domain_args_doc}
/// The set of arguments for Domain.
/// {@endtemplate}
/// {@macro pulumi_managedidentities_v1_domain_args_doc}
class const DomainArgs({
  /// Optional. The name of delegated administrator account used to perform Active Directory operations. If not specified, `setupadmin` will be used.
  final pulumi.Input<String?>? admin,

  /// Optional. Configuration for audit logs. True if audit logs are enabled, else false. Default is audit logs disabled.
  final pulumi.Input<bool?>? auditLogsEnabled,

  /// Optional. The full names of the Google Compute Engine [networks](/compute/docs/networks-and-firewalls#networks) the domain instance is connected to. Networks can be added using UpdateDomain. The domain is only available on networks listed in `authorized_networks`. If CIDR subnets overlap between networks, domain creation will fail.
  final pulumi.Input<List<String>?>? authorizedNetworks,

  /// Required. The fully qualified domain name. e.g. mydomain.myorganization.com, with the following restrictions: * Must contain only lowercase letters, numbers, periods and hyphens. * Must start with a letter. * Must contain between 2-64 characters. * Must end with a number or a letter. * Must not start with period. * First segment length (mydomain for example above) shouldn't exceed 15 chars. * The last segment cannot be fully numeric. * Must be unique within the customer project.
  required final pulumi.Input<String> domainName,

  /// Optional. Resource labels that can contain user-provided metadata.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Locations where domain needs to be provisioned. regions e.g. us-west1 or us-east4 Service supports up to 4 locations at once. Each location will use a /26 block.
  required final pulumi.Input<List<String>> locations,

  /// The unique name of the domain using the form: `projects/{project_id}/locations/global/domains/{domain_name}`.
  required final pulumi.Input<String> name,
  final pulumi.Input<String?>? project,

  /// The CIDR range of internal addresses that are reserved for this domain. Reserved networks must be /24 or larger. Ranges must be unique and non-overlapping with existing subnets in [Domain].[authorized_networks].
  required final pulumi.Input<String> reservedIpRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admin': ?admin,
      'auditLogsEnabled': ?auditLogsEnabled,
      'authorizedNetworks': ?authorizedNetworks,
      'domainName': domainName,
      'labels': ?labels,
      'locations': locations,
      'name': name,
      'project': ?project,
      'reservedIpRange': reservedIpRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admin: pulumi.decodeOptionalInput(map['admin'], pulumi.decodeString),
      auditLogsEnabled: pulumi.decodeOptionalInput(
        map['auditLogsEnabled'],
        pulumi.decodeBool,
      ),
      authorizedNetworks: pulumi.decodeOptionalInput(
        map['authorizedNetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reservedIpRange: pulumi.decodeInput(
        map['reservedIpRange'],
        pulumi.decodeString,
      ),
    );
  }
}
