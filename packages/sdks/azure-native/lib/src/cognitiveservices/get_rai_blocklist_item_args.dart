// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_get_rai_blocklist_item_args_doc}
/// Arguments for getRaiBlocklistItem.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_get_rai_blocklist_item_args_doc}
class const GetRaiBlocklistItemArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// The name of the RaiBlocklist Item associated with the custom blocklist
  required final pulumi.Input<String> raiBlocklistItemName,

  /// The name of the RaiBlocklist associated with the Cognitive Services Account
  required final pulumi.Input<String> raiBlocklistName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'raiBlocklistItemName': raiBlocklistItemName,
      'raiBlocklistName': raiBlocklistName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      raiBlocklistItemName: pulumi.decodeInput(
        map['raiBlocklistItemName'],
        pulumi.decodeString,
      ),
      raiBlocklistName: pulumi.decodeInput(
        map['raiBlocklistName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
