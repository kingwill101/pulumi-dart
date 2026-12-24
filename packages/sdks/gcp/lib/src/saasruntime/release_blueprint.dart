// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReleaseBlueprint({
  /// (Output)
  /// Type of the engine used to actuate the blueprint. e.g. terraform, helm etc.
  final pulumi.Input<String?>? engine,

  /// URI to a blueprint used by the Unit (required unless unitKind or release is
  /// set).
  final pulumi.Input<String?>? package,

  /// (Output)
  /// Version metadata if present on the blueprint.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine': ?engine,
      'package': ?package,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      package: pulumi.decodeOptionalInput(map['package'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
