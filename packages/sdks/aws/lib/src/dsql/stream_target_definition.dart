// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_target_definition_kinesis.dart';

class const StreamTargetDefinition({
  /// Kinesis stream target configuration. See `target_definition.kinesis` Block below.
  required final pulumi.Input<StreamTargetDefinitionKinesis> kinesis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesis':
          pulumi.Input.mapInputValue<
            StreamTargetDefinitionKinesis,
            Map<String, dynamic>
          >(kinesis, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesis: pulumi.decodeObjectInput(
        map['kinesis'],
        StreamTargetDefinitionKinesis.fromMap,
      ),
    );
  }
}
