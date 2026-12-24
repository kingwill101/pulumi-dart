// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_m365securityandcompliance_get_private_link_services_for_m365_compliance_center_args_doc}
/// Arguments for getPrivateLinkServicesForM365ComplianceCenter.
/// {@endtemplate}
/// {@macro pulumi_m365securityandcompliance_get_private_link_services_for_m365_compliance_center_args_doc}
class const GetPrivateLinkServicesForM365ComplianceCenterArgs({
  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the service instance.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
