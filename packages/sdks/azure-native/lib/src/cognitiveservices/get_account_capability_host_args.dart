// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_get_account_capability_host_args_doc}
/// Arguments for getAccountCapabilityHost.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_get_account_capability_host_args_doc}
class const GetAccountCapabilityHostArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// The name of the capability host associated with the Cognitive Services Resource
  required final pulumi.Input<String> capabilityHostName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'capabilityHostName': capabilityHostName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      capabilityHostName: pulumi.decodeInput(
        map['capabilityHostName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
