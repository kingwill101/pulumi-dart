// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_windowsesu_get_multiple_activation_key_args_doc}
/// Arguments for getMultipleActivationKey.
/// {@endtemplate}
/// {@macro pulumi_windowsesu_get_multiple_activation_key_args_doc}
class const GetMultipleActivationKeyArgs({
  /// The name of the MAK key.
  required final pulumi.Input<String> multipleActivationKeyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multipleActivationKeyName': multipleActivationKeyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multipleActivationKeyName: pulumi.decodeInput(
        map['multipleActivationKeyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
