// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ActionCustom resources.
class const ActionCustomState({
  /// Specifies the JSON Blob defining the Body of this Custom Action.
  final pulumi.Input<String?>? body,

  /// Specifies the ID of the Logic App Workflow. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? logicAppId,

  /// Specifies the name of the HTTP Action to be created within the Logic App Workflow. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This name must be unique across all Actions within the Logic App Workflow.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'logicAppId': ?logicAppId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      logicAppId: pulumi.decodeOptionalInput(
        map['logicAppId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
