// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UnitDependency({
  /// (Output)
  /// Alias for the name of the dependency.
  final pulumi.Input<String?>? alias,

  /// (Output)
  /// A reference to the Unit object.
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alias': ?alias, 'unit': ?unit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
