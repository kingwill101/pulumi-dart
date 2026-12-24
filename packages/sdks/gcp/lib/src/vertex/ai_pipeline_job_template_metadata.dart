// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiPipelineJobTemplateMetadata({
  /// (Output)
  /// The versionName in artifact registry.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
