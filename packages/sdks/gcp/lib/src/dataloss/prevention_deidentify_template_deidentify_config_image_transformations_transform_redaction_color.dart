// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDeidentifyTemplateDeidentifyConfigImageTransformationsTransformRedactionColor({
  /// The amount of blue in the color as a value in the interval [0, 1].
  final pulumi.Input<double?>? blue,

  /// The amount of green in the color as a value in the interval [0, 1].
  final pulumi.Input<double?>? green,

  /// The amount of red in the color as a value in the interval [0, 1].
  final pulumi.Input<double?>? red,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'blue': ?blue, 'green': ?green, 'red': ?red};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blue: pulumi.decodeOptionalInput(map['blue'], pulumi.decodeNumber),
      green: pulumi.decodeOptionalInput(map['green'], pulumi.decodeNumber),
      red: pulumi.decodeOptionalInput(map['red'], pulumi.decodeNumber),
    );
  }
}
