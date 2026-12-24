// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_get_rai_tool_label_args_doc}
/// Arguments for getRaiToolLabel.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_get_rai_tool_label_args_doc}
class const GetRaiToolLabelArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// The name of the Rai Tool Label
  required final pulumi.Input<String> raiToolConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'raiToolConnectionName': raiToolConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      raiToolConnectionName: pulumi.decodeInput(
        map['raiToolConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
