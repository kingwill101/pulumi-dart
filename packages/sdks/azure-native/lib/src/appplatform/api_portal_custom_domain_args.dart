// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_portal_custom_domain_properties.dart';

/// {@template pulumi_appplatform_api_portal_custom_domain_args_doc}
/// The set of arguments for ApiPortalCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_appplatform_api_portal_custom_domain_args_doc}
class const ApiPortalCustomDomainArgs({
  /// The name of API portal.
  required final pulumi.Input<String> apiPortalName,

  /// The name of the API portal custom domain.
  final pulumi.Input<String?>? domainName,

  /// The properties of custom domain for API portal
  final pulumi.Input<ApiPortalCustomDomainProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiPortalName': apiPortalName,
      'domainName': ?domainName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ApiPortalCustomDomainProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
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
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ApiPortalCustomDomainProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
