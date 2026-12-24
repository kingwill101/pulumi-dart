// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserFlowAttribute resources.
class const UserFlowAttributeState({
  /// The type of the user flow attribute. Values include `builtIn`, `custom` or `required`.
  final pulumi.Input<String?>? attributeType,

  /// The data type of the user flow attribute. Possible values are `boolean`, `dateTime`, `int64`, `string` or `stringCollection`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? dataType,

  /// The description of the user flow attribute that is shown to the user at the time of sign-up.
  final pulumi.Input<String?>? description,

  /// The display name of the user flow attribute. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeType': ?attributeType,
      'dataType': ?dataType,
      'description': ?description,
      'displayName': ?displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeType: pulumi.decodeOptionalInput(
        map['attributeType'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
    );
  }
}
