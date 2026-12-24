import 'package:pulumi/pulumi.dart' as pulumi;

enum NumberEnum(@override final double wireValue)
    implements pulumi.PulumiEnum<double> {
  zeroPointOne(0.1),
  one(1);

  static NumberEnum fromValue(double value) => switch (value) {
    0.1 => .zeroPointOne,
    1 => .one,
    _ => throw ArgumentError('Unknown NumberEnum value: $value'),
  };
}
