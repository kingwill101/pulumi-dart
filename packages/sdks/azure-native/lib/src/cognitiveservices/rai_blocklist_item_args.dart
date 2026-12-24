// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_blocklist_item_properties.dart';

/// {@template pulumi_cognitiveservices_rai_blocklist_item_args_doc}
/// The set of arguments for RaiBlocklistItem.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_rai_blocklist_item_args_doc}
class const RaiBlocklistItemArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Properties of Cognitive Services RaiBlocklist Item.
  final pulumi.Input<RaiBlocklistItemProperties?>? properties,

  /// The name of the RaiBlocklist Item associated with the custom blocklist
  final pulumi.Input<String?>? raiBlocklistItemName,

  /// The name of the RaiBlocklist associated with the Cognitive Services Account
  required final pulumi.Input<String> raiBlocklistName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RaiBlocklistItemProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'raiBlocklistItemName': ?raiBlocklistItemName,
      'raiBlocklistName': raiBlocklistName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RaiBlocklistItemProperties.fromMap,
      ),
      raiBlocklistItemName: pulumi.decodeOptionalInput(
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
