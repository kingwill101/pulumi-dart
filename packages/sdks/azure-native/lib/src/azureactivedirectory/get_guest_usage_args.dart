// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azureactivedirectory_get_guest_usage_args_doc}
/// Arguments for getGuestUsage.
/// {@endtemplate}
/// {@macro pulumi_azureactivedirectory_get_guest_usage_args_doc}
class const GetGuestUsageArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The initial domain name of the Azure AD B2C tenant.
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
