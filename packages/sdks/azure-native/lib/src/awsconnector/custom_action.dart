// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_definition.dart';

/// Definition of CustomAction
class const CustomAction({
  /// Property actionDefinition
  final pulumi.Input<ActionDefinition?>? actionDefinition,

  /// Property actionName
  final pulumi.Input<String?>? actionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            ActionDefinition,
            Map<String, dynamic>
          >(actionDefinition, (value) => value.toMap()),
      'actionName': ?actionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionDefinition: pulumi.decodeOptionalObjectInput(
        map['actionDefinition'],
        ActionDefinition.fromMap,
      ),
      actionName: pulumi.decodeOptionalInput(
        map['actionName'],
        pulumi.decodeString,
      ),
    );
  }
}
