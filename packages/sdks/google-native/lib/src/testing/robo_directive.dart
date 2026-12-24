// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'robo_directive_action_type.dart';

/// Directs Robo to interact with a specific UI element if it is encountered during the crawl. Currently, Robo can perform text entry or element click.
class const RoboDirective({
  /// The type of action that Robo should perform on the specified element.
  required final pulumi.Input<RoboDirectiveActionType> actionType,

  /// The text that Robo is directed to set. If left empty, the directive will be treated as a CLICK on the element matching the resource_name.
  final pulumi.Input<String?>? inputText,

  /// The android resource name of the target UI element. For example, in Java: R.string.foo in xml: @string/foo Only the "foo" part is needed. Reference doc: https://developer.android.com/guide/topics/resources/accessing-resources.html
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': pulumi.Input.mapInputValue<RoboDirectiveActionType, String>(
        actionType,
        (value) => value.wireValue,
      ),
      'inputText': ?inputText,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeEnumInput(
        map['actionType'],
        RoboDirectiveActionType.fromValue,
      ),
      inputText: pulumi.decodeOptionalInput(
        map['inputText'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
