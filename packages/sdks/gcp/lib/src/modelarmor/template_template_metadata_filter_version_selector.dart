// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TemplateTemplateMetadataFilterVersionSelector({
  /// A predefined filter version alias. The template automatically follows the
  /// version this alias points to.
  /// Possible values:
  /// FILTER_VERSION_ALIAS_STABLE
  /// FILTER_VERSION_ALIAS_LATEST
  final pulumi.Input<String?>? alias,

  /// Pins the template to a specific, immutable filter version. Expected
  /// format is a case-sensitive string such as 'v1' or 'v2'.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alias': ?alias, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
