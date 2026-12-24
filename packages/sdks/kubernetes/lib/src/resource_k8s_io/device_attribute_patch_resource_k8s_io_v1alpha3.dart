// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DeviceAttribute must have exactly one field set.
class const DeviceAttributePatchResourceK8sIoV1alpha3({
  /// BoolValue is a true/false value.
  final pulumi.Input<bool?>? bool_,

  /// IntValue is a number.
  final pulumi.Input<int?>? int_,

  /// StringValue is a string. Must not be longer than 64 characters.
  final pulumi.Input<String?>? string_,

  /// VersionValue is a semantic version according to semver.org spec 2.0.0. Must not be longer than 64 characters.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bool': ?bool_,
      'int': ?int_,
      'string': ?string_,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bool_: pulumi.decodeOptionalInput(map['bool'], pulumi.decodeBool),
      int_: pulumi.decodeOptionalInput(map['int'], pulumi.decodeInt),
      string_: pulumi.decodeOptionalInput(map['string'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
