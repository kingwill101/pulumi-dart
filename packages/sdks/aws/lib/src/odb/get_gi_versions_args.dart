// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_odb_get_gi_versions_get_gi_versions_args_doc}
/// Arguments for getGiVersions.
/// {@endtemplate}
/// {@macro pulumi_odb_get_gi_versions_get_gi_versions_args_doc}
class const GetGiVersionsArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// System shape.
  final pulumi.Input<String?>? shape,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'shape': ?shape};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shape: pulumi.decodeOptionalInput(map['shape'], pulumi.decodeString),
    );
  }
}
