// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_tool_label_properties.dart';

/// {@template pulumi_cognitiveservices_rai_tool_label_args_doc}
/// The set of arguments for RaiToolLabel.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_rai_tool_label_args_doc}
class const RaiToolLabelArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Properties of the RAI Tool Label.
  final pulumi.Input<RaiToolLabelProperties?>? properties,

  /// The name of the Rai Tool Label
  final pulumi.Input<String?>? raiToolConnectionName,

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
            RaiToolLabelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'raiToolConnectionName': ?raiToolConnectionName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RaiToolLabelProperties.fromMap,
      ),
      raiToolConnectionName: pulumi.decodeOptionalInput(
        map['raiToolConnectionName'],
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
