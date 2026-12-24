// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkedAccessCheckResponse({
  /// The action name.
  final pulumi.Input<String?>? actionName,

  /// The linked action.
  final pulumi.Input<String?>? linkedAction,

  /// The linked action verb.
  final pulumi.Input<String?>? linkedActionVerb,

  /// The linked property.
  final pulumi.Input<String?>? linkedProperty,

  /// The linked type.
  final pulumi.Input<String?>? linkedType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionName': ?actionName,
      'linkedAction': ?linkedAction,
      'linkedActionVerb': ?linkedActionVerb,
      'linkedProperty': ?linkedProperty,
      'linkedType': ?linkedType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeOptionalInput(
        map['actionName'],
        pulumi.decodeString,
      ),
      linkedAction: pulumi.decodeOptionalInput(
        map['linkedAction'],
        pulumi.decodeString,
      ),
      linkedActionVerb: pulumi.decodeOptionalInput(
        map['linkedActionVerb'],
        pulumi.decodeString,
      ),
      linkedProperty: pulumi.decodeOptionalInput(
        map['linkedProperty'],
        pulumi.decodeString,
      ),
      linkedType: pulumi.decodeOptionalInput(
        map['linkedType'],
        pulumi.decodeString,
      ),
    );
  }
}
