// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_list_whois_by_domain_args_doc}
/// Arguments for listWhoisByDomain.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_list_whois_by_domain_args_doc}
class const ListWhoisByDomainArgs({
  /// The domain name
  final pulumi.Input<String?>? domain,

  /// Enrichment type
  required final pulumi.Input<String> enrichmentType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'enrichmentType': enrichmentType,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      enrichmentType: pulumi.decodeInput(
        map['enrichmentType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
