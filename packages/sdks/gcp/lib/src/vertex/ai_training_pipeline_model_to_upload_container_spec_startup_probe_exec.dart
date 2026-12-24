// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiTrainingPipelineModelToUploadContainerSpecStartupProbeExec({
  /// Command is the command line to execute inside the container.
  final pulumi.Input<List<String>?>? commands,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'commands': ?commands};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
