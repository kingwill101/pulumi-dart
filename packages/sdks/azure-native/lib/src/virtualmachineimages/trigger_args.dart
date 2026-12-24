// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_virtualmachineimages_trigger_args_doc}
/// The set of arguments for Trigger.
/// {@endtemplate}
/// {@macro pulumi_virtualmachineimages_trigger_args_doc}
class const TriggerArgs({
  /// The name of the image Template
  required final pulumi.Input<String> imageTemplateName,

  /// The kind of trigger.
  required final pulumi.Input<String> kind,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the trigger
  final pulumi.Input<String?>? triggerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageTemplateName': imageTemplateName,
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'triggerName': ?triggerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageTemplateName: pulumi.decodeInput(
        map['imageTemplateName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      triggerName: pulumi.decodeOptionalInput(
        map['triggerName'],
        pulumi.decodeString,
      ),
    );
  }
}
