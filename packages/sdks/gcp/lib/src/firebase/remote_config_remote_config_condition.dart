// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RemoteConfigRemoteConfigCondition({
  /// The logic of this condition.
  /// See the documentation regarding
  /// [Condition
  /// Expressions](https://firebase.google.com/docs/remote-config/condition-reference)
  /// for the expected syntax of this field.
  required final pulumi.Input<String> expression,

  /// A non-empty and unique name of this condition.
  required final pulumi.Input<String> name,

  /// The color associated with this condition for display purposes in the Firebase Console.
  /// Not specifying this value results in the Console picking an arbitrary color to associate with the condition.
  /// Possible values are: `BLUE`, `BROWN`, `CYAN`, `DEEP_ORANGE`, `GREEN`, `INDIGO`, `LIME`, `ORANGE`, `PINK`, `PURPLE`, `TEAL`.
  final pulumi.Input<String?>? tagColor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expression': expression,
      'name': name,
      'tagColor': ?tagColor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tagColor: pulumi.decodeOptionalInput(
        map['tagColor'],
        pulumi.decodeString,
      ),
    );
  }
}
