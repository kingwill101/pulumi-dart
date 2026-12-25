import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectAuthPoliciesPasswordStrength({
  /// Whether it must contain a lowercase letter. Defaults to `false`.
  final pulumi.Input<bool?>? lowercase,

  /// The minimum length, from 8 to 256. Defaults to `8`.
  final pulumi.Input<int?>? min,

  /// Whether it must contain a digit. Defaults to `false`.
  final pulumi.Input<bool?>? number,

  /// Whether it must contain a symbol. Defaults to `false`.
  final pulumi.Input<bool?>? symbols,

  /// Whether it must contain an uppercase letter. Defaults to `false`.
  final pulumi.Input<bool?>? uppercase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lowercase': ?lowercase,
      'min': ?min,
      'number': ?number,
      'symbols': ?symbols,
      'uppercase': ?uppercase,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lowercase: pulumi.decodeOptionalInput(
        map['lowercase'],
        pulumi.decodeBool,
      ),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
      number: pulumi.decodeOptionalInput(map['number'], pulumi.decodeBool),
      symbols: pulumi.decodeOptionalInput(map['symbols'], pulumi.decodeBool),
      uppercase: pulumi.decodeOptionalInput(
        map['uppercase'],
        pulumi.decodeBool,
      ),
    );
  }
}
