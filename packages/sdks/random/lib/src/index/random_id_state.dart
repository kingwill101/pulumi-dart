// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RandomId resources.
class const RandomIdState({
  /// The generated id presented in base64 without additional transformations.
  final pulumi.Input<String?>? b64Std,

  /// The generated id presented in base64, using the URL-friendly character set: case-sensitive letters, digits and the characters `_` and `-`.
  final pulumi.Input<String?>? b64Url,

  /// The number of random bytes to produce. The minimum value is 1, which produces eight bits of randomness.
  final pulumi.Input<int?>? byteLength,

  /// The generated id presented in non-padded decimal digits.
  final pulumi.Input<String?>? dec,

  /// The generated id presented in padded hexadecimal digits. This result will always be twice as long as the requested byte length.
  final pulumi.Input<String?>? hex,

  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// Arbitrary string to prefix the output value with. This string is supplied as-is, meaning it is not guaranteed to be URL-safe or base64 encoded.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'b64Std': ?b64Std,
      'b64Url': ?b64Url,
      'byteLength': ?byteLength,
      'dec': ?dec,
      'hex': ?hex,
      'keepers': ?keepers,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      b64Std: pulumi.decodeOptionalInput(map['b64Std'], pulumi.decodeString),
      b64Url: pulumi.decodeOptionalInput(map['b64Url'], pulumi.decodeString),
      byteLength: pulumi.decodeOptionalInput(
        map['byteLength'],
        pulumi.decodeInt,
      ),
      dec: pulumi.decodeOptionalInput(map['dec'], pulumi.decodeString),
      hex: pulumi.decodeOptionalInput(map['hex'], pulumi.decodeString),
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
