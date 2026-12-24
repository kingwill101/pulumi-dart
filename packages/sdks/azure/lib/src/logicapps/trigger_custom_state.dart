// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TriggerCustom resources.
class const TriggerCustomState({
  /// Specifies the JSON Blob defining the Body of this Custom Trigger.
  final pulumi.Input<String?>? body,

  /// The URL of the Trigger within the Logic App Workflow. For use with certain resources like monitorActionGroup and security_center_automation.
  final pulumi.Input<String?>? callbackUrl,

  /// Specifies the ID of the Logic App Workflow. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? logicAppId,

  /// Specifies the name of the HTTP Trigger to be created within the Logic App Workflow. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This name must be unique across all Triggers within the Logic App Workflow.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'callbackUrl': ?callbackUrl,
      'logicAppId': ?logicAppId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      callbackUrl: pulumi.decodeOptionalInput(
        map['callbackUrl'],
        pulumi.decodeString,
      ),
      logicAppId: pulumi.decodeOptionalInput(
        map['logicAppId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
