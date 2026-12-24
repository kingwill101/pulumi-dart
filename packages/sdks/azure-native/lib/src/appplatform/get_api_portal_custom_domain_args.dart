// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_api_portal_custom_domain_args_doc}
/// Arguments for getApiPortalCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_api_portal_custom_domain_args_doc}
class const GetApiPortalCustomDomainArgs({
  /// The name of API portal.
  required final pulumi.Input<String> apiPortalName,

  /// The name of the API portal custom domain.
  required final pulumi.Input<String> domainName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiPortalName': apiPortalName,
      'domainName': domainName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiPortalName: pulumi.decodeInput(
        map['apiPortalName'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
