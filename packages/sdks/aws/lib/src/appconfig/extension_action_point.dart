// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_action_point_action.dart';

class const ExtensionActionPoint({
  /// Action the extension performs during the AppConfig workflow. Detailed below.
  required final pulumi.Input<List<ExtensionActionPointAction>> actions,

  /// Point at which to perform the defined actions. Valid points are `PRE_CREATE_HOSTED_CONFIGURATION_VERSION`, `PRE_START_DEPLOYMENT`, `ON_DEPLOYMENT_START`, `ON_DEPLOYMENT_STEP`, `ON_DEPLOYMENT_BAKING`, `ON_DEPLOYMENT_COMPLETE`, `ON_DEPLOYMENT_ROLLED_BACK`.
  required final pulumi.Input<String> point,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<ExtensionActionPointAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  ExtensionActionPointAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'point': point,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, ExtensionActionPointAction.fromMap),
      ),
      point: pulumi.decodeInput(map['point'], pulumi.decodeString),
    );
  }
}
