// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'afddomain_https_parameters.dart';
import 'resource_reference.dart';

/// {@template pulumi_cdn_afdcustom_domain_args_doc}
/// The set of arguments for AFDCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_cdn_afdcustom_domain_args_doc}
class const AFDCustomDomainArgs({
  /// Resource reference to the Azure DNS zone
  final pulumi.Input<ResourceReference?>? azureDnsZone,

  /// Name of the domain under the profile which is unique globally.
  final pulumi.Input<String?>? customDomainName,

  /// Key-Value pair representing migration properties for domains.
  final pulumi.Input<Map<String, String>?>? extendedProperties,

  /// The host name of the domain. Must be a domain name.
  required final pulumi.Input<String> hostName,

  /// Resource reference to the Azure resource where custom domain ownership was prevalidated
  final pulumi.Input<ResourceReference?>? preValidatedCustomDomainResourceId,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The configuration specifying how to enable HTTPS for the domain - using AzureFrontDoor managed certificate or user's own certificate. If not specified, enabling ssl uses AzureFrontDoor managed certificate by default.
  final pulumi.Input<AFDDomainHttpsParameters?>? tlsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureDnsZone':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(azureDnsZone, (value) => value.toMap()),
      'customDomainName': ?customDomainName,
      'extendedProperties': ?extendedProperties,
      'hostName': hostName,
      'preValidatedCustomDomainResourceId':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(preValidatedCustomDomainResourceId, (value) => value.toMap()),
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'tlsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AFDDomainHttpsParameters,
            Map<String, dynamic>
          >(tlsSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDnsZone: pulumi.decodeOptionalObjectInput(
        map['azureDnsZone'],
        ResourceReference.fromMap,
      ),
      customDomainName: pulumi.decodeOptionalInput(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      extendedProperties: pulumi.decodeOptionalInput(
        map['extendedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      preValidatedCustomDomainResourceId: pulumi.decodeOptionalObjectInput(
        map['preValidatedCustomDomainResourceId'],
        ResourceReference.fromMap,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tlsSettings: pulumi.decodeOptionalObjectInput(
        map['tlsSettings'],
        AFDDomainHttpsParameters.fromMap,
      ),
    );
  }
}
