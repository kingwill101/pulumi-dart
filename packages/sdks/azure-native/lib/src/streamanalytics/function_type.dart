// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A function object, containing all information associated with the named function. All functions are contained under a streaming job.
class const FunctionType({
  /// Resource name
  final pulumi.Input<String?>? name,

  /// The properties that are associated with a function.
  final pulumi.Input<dynamic>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'properties': ?properties};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
    );
  }
}
