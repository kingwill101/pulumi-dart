// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logicapps_action_custom_action_custom_args_doc}
/// The set of arguments for ActionCustom.
/// {@endtemplate}
/// {@macro pulumi_logicapps_action_custom_action_custom_args_doc}
class const ActionCustomArgs({
  /// Specifies the JSON Blob defining the Body of this Custom Action.
  required final pulumi.Input<String> body,

  /// Specifies the ID of the Logic App Workflow. Changing this forces a new resource to be created.
  required final pulumi.Input<String> logicAppId,

  /// Specifies the name of the HTTP Action to be created within the Logic App Workflow. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This name must be unique across all Actions within the Logic App Workflow.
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
