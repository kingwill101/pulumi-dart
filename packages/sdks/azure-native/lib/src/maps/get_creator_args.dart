// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maps_get_creator_args_doc}
/// Arguments for getCreator.
/// {@endtemplate}
/// {@macro pulumi_maps_get_creator_args_doc}
class const GetCreatorArgs({
  /// The name of the Maps Account.
  required final pulumi.Input<String> accountName,

  /// The name of the Maps Creator instance.
  required final pulumi.Input<String> creatorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'creatorName': creatorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      creatorName: pulumi.decodeInput(map['creatorName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
