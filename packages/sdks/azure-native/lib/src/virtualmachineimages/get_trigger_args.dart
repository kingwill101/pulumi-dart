// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_virtualmachineimages_get_trigger_args_doc}
/// Arguments for getTrigger.
/// {@endtemplate}
/// {@macro pulumi_virtualmachineimages_get_trigger_args_doc}
class const GetTriggerArgs({
  /// The name of the image Template
  required final pulumi.Input<String> imageTemplateName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the trigger
  required final pulumi.Input<String> triggerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageTemplateName': imageTemplateName,
      'resourceGroupName': resourceGroupName,
      'triggerName': triggerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageTemplateName: pulumi.decodeInput(
        map['imageTemplateName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      triggerName: pulumi.decodeInput(map['triggerName'], pulumi.decodeString),
    );
  }
}
