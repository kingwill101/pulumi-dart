import 'package:pulumi/pulumi.dart' as pulumi;

enum IntEnumMod(@override final int wireValue)
    implements pulumi.PulumiEnum<int> {
  intOne(1),
  intTwo(2);

  static IntEnumMod fromValue(int value) => switch (value) {
    1 => .intOne,
    2 => .intTwo,
    _ => throw ArgumentError('Unknown IntEnumMod value: $value'),
  };
}
