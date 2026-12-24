// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_afdcustom_domain_args_doc}
/// Arguments for getAFDCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_afdcustom_domain_args_doc}
class const GetAFDCustomDomainArgs({
  /// Name of the domain under the profile which is unique globally.
  required final pulumi.Input<String> customDomainName,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDomainName': customDomainName,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDomainName: pulumi.decodeInput(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
