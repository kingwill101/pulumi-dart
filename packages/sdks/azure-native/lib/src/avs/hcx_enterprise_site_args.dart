// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_hcx_enterprise_site_args_doc}
/// The set of arguments for HcxEnterpriseSite.
/// {@endtemplate}
/// {@macro pulumi_avs_hcx_enterprise_site_args_doc}
class const HcxEnterpriseSiteArgs({
  /// Name of the HCX Enterprise Site
  final pulumi.Input<String?>? hcxEnterpriseSiteName,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hcxEnterpriseSiteName': ?hcxEnterpriseSiteName,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hcxEnterpriseSiteName: pulumi.decodeOptionalInput(
        map['hcxEnterpriseSiteName'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
