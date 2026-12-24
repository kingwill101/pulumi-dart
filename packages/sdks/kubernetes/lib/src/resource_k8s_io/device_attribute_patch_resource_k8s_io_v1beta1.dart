// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DeviceAttribute must have exactly one field set.
class const DeviceAttributePatchResourceK8sIoV1beta1({
  /// BoolValue is a true/false value.
  final pulumi.Input<bool?>? bool_,

  /// BoolValues is a non-empty list of true/false values.
  final pulumi.Input<List<bool>?>? bools,

  /// IntValue is a number.
  final pulumi.Input<int?>? int_,

  /// IntValues is a non-empty list of numbers.
  ///
  /// This is an alpha field and requires enabling the DRAListTypeAttributes feature gate.
  final pulumi.Input<List<int>?>? ints,

  /// StringValue is a string. Must not be longer than 64 characters.
  final pulumi.Input<String?>? string_,

  /// StringValues is a non-empty list of strings. Each string must not be longer than 64 characters.
  ///
  /// This is an alpha field and requires enabling the DRAListTypeAttributes feature gate.
  final pulumi.Input<List<String>?>? strings,

  /// VersionValue is a semantic version according to semver.org spec 2.0.0. Must not be longer than 64 characters.
  final pulumi.Input<String?>? version,

  /// VersionValues is a non-empty list of semantic versions according to semver.org spec 2.0.0. Each version string must not be longer than 64 characters.
  ///
  /// This is an alpha field and requires enabling the DRAListTypeAttributes feature gate.
  final pulumi.Input<List<String>?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bool': ?bool_,
      'bools': ?bools,
      'int': ?int_,
      'ints': ?ints,
      'string': ?string_,
      'strings': ?strings,
      'version': ?version,
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bool_: pulumi.decodeOptionalInput(map['bool'], pulumi.decodeBool),
      bools: pulumi.decodeOptionalInput(
        map['bools'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      int_: pulumi.decodeOptionalInput(map['int'], pulumi.decodeInt),
      ints: pulumi.decodeOptionalInput(
        map['ints'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      string_: pulumi.decodeOptionalInput(map['string'], pulumi.decodeString),
      strings: pulumi.decodeOptionalInput(
        map['strings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
