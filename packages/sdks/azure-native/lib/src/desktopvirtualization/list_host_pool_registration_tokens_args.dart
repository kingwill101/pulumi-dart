// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_list_host_pool_registration_tokens_args_doc}
/// Arguments for listHostPoolRegistrationTokens.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_list_host_pool_registration_tokens_args_doc}
class const ListHostPoolRegistrationTokensArgs({
  /// The name of the host pool within the specified resource group
  required final pulumi.Input<String> hostPoolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostPoolName': hostPoolName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostPoolName: pulumi.decodeInput(
        map['hostPoolName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
