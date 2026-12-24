// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logicapps_trigger_custom_trigger_custom_args_doc}
/// The set of arguments for TriggerCustom.
/// {@endtemplate}
/// {@macro pulumi_logicapps_trigger_custom_trigger_custom_args_doc}
class const TriggerCustomArgs({
  /// Specifies the JSON Blob defining the Body of this Custom Trigger.
  required final pulumi.Input<String> body,

  /// Specifies the ID of the Logic App Workflow. Changing this forces a new resource to be created.
  required final pulumi.Input<String> logicAppId,

  /// Specifies the name of the HTTP Trigger to be created within the Logic App Workflow. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This name must be unique across all Triggers within the Logic App Workflow.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': body,
      'logicAppId': logicAppId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeInput(map['body'], pulumi.decodeString),
      logicAppId: pulumi.decodeInput(map['logicAppId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
