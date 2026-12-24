// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_engagementfabric_list_account_channel_types_args_doc}
/// Arguments for listAccountChannelTypes.
/// {@endtemplate}
/// {@macro pulumi_engagementfabric_list_account_channel_types_args_doc}
class const ListAccountChannelTypesArgs({
  /// Account Name
  required final pulumi.Input<String> accountName,

  /// Resource Group Name
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
