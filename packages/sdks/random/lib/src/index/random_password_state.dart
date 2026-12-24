// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RandomPassword resources.
class const RandomPasswordState({
  /// A bcrypt hash of the generated random password. **NOTE**: If the generated random password is greater than 72 bytes in length, `bcryptHash` will contain a hash of the first 72 bytes.
  final pulumi.Input<String?>? bcryptHash,

  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// The length of the password desired. The minimum value for length is 1 and, length must also be &gt;= (`minUpper` + `minLower` + `minNumeric` + `minSpecial`).
  final pulumi.Input<int?>? length,

  /// Include lowercase alphabet characters in the result. Default value is `true`.
  final pulumi.Input<bool?>? lower,

  /// Minimum number of lowercase alphabet characters in the result. Default value is `0`.
  final pulumi.Input<int?>? minLower,

  /// Minimum number of numeric characters in the result. Default value is `0`.
  final pulumi.Input<int?>? minNumeric,

  /// Minimum number of special characters in the result. Default value is `0`.
  final pulumi.Input<int?>? minSpecial,

  /// Minimum number of uppercase alphabet characters in the result. Default value is `0`.
  final pulumi.Input<int?>? minUpper,

  /// Include numeric characters in the result. Default value is `true`. If `number`, `upper`, `lower`, and `special` are all configured, at least one of them must be set to `true`. **NOTE**: This is deprecated, use `numeric` instead.
  final pulumi.Input<bool?>? number,

  /// Include numeric characters in the result. Default value is `true`. If `numeric`, `upper`, `lower`, and `special` are all configured, at least one of them must be set to `true`.
  final pulumi.Input<bool?>? numeric,

  /// Supply your own list of special characters to use for password generation.  This overrides the default character list in the special argument.  The `special` argument must still be set to true for any overwritten characters to be used in generation.
  final pulumi.Input<String?>? overrideSpecial,

  /// The generated random password.
  final pulumi.Input<String?>? result,

  /// Include special characters in the result. These are `!@#$%&*()-_=+[]{}&lt;&gt;:?`. Default value is `true`.
  final pulumi.Input<bool?>? special,

  /// Include uppercase alphabet characters in the result. Default value is `true`.
  final pulumi.Input<bool?>? upper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bcryptHash': ?bcryptHash,
      'keepers': ?keepers,
      'length': ?length,
      'lower': ?lower,
      'minLower': ?minLower,
      'minNumeric': ?minNumeric,
      'minSpecial': ?minSpecial,
      'minUpper': ?minUpper,
      'number': ?number,
      'numeric': ?numeric,
      'overrideSpecial': ?overrideSpecial,
      'result': ?result,
      'special': ?special,
      'upper': ?upper,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bcryptHash: pulumi.decodeOptionalInput(
        map['bcryptHash'],
        pulumi.decodeString,
      ),
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      length: pulumi.decodeOptionalInput(map['length'], pulumi.decodeInt),
      lower: pulumi.decodeOptionalInput(map['lower'], pulumi.decodeBool),
      minLower: pulumi.decodeOptionalInput(map['minLower'], pulumi.decodeInt),
      minNumeric: pulumi.decodeOptionalInput(
        map['minNumeric'],
        pulumi.decodeInt,
      ),
      minSpecial: pulumi.decodeOptionalInput(
        map['minSpecial'],
        pulumi.decodeInt,
      ),
      minUpper: pulumi.decodeOptionalInput(map['minUpper'], pulumi.decodeInt),
      number: pulumi.decodeOptionalInput(map['number'], pulumi.decodeBool),
      numeric: pulumi.decodeOptionalInput(map['numeric'], pulumi.decodeBool),
      overrideSpecial: pulumi.decodeOptionalInput(
        map['overrideSpecial'],
        pulumi.decodeString,
      ),
      result: pulumi.decodeOptionalInput(map['result'], pulumi.decodeString),
      special: pulumi.decodeOptionalInput(map['special'], pulumi.decodeBool),
      upper: pulumi.decodeOptionalInput(map['upper'], pulumi.decodeBool),
    );
  }
}
