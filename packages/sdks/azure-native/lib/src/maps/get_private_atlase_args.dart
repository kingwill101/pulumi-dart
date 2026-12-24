// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maps_get_private_atlase_args_doc}
/// Arguments for getPrivateAtlase.
/// {@endtemplate}
/// {@macro pulumi_maps_get_private_atlase_args_doc}
class const GetPrivateAtlaseArgs({
  /// The name of the Maps Account.
  required final pulumi.Input<String> accountName,

  /// The name of the Private Atlas instance.
  required final pulumi.Input<String> privateAtlasName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'privateAtlasName': privateAtlasName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      privateAtlasName: pulumi.decodeInput(
        map['privateAtlasName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
