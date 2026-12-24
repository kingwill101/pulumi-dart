// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineStageActionOutputArtifactsForComputeAction({
  /// A list of the files to associate with the output artifact that will be exported from the compute action.
  final pulumi.Input<List<String>?>? files,

  /// The name of the output artifact.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'files': ?files, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
