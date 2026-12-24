// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_custom_domain_properties.dart';

/// {@template pulumi_appplatform_gateway_custom_domain_args_doc}
/// The set of arguments for GatewayCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_appplatform_gateway_custom_domain_args_doc}
class const GatewayCustomDomainArgs({
  /// The name of the Spring Cloud Gateway custom domain.
  final pulumi.Input<String?>? domainName,

  /// The name of Spring Cloud Gateway.
  required final pulumi.Input<String> gatewayName,

  /// The properties of custom domain for Spring Cloud Gateway
  final pulumi.Input<GatewayCustomDomainProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'gatewayName': gatewayName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayCustomDomainProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GatewayCustomDomainProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
