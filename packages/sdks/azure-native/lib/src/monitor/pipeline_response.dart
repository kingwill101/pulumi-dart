// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Pipeline Info.
class const PipelineResponse({
  /// Reference to exporters configured for the pipeline.
  required final pulumi.Input<List<String>> exporters,

  /// Name of the pipeline.
  required final pulumi.Input<String> name,

  /// Reference to processors configured for the pipeline.
  final pulumi.Input<List<String>?>? processors,

  /// Reference to receivers configured for the pipeline.
  required final pulumi.Input<List<String>> receivers,

  /// The type of pipeline
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exporters': exporters,
      'name': name,
      'processors': ?processors,
      'receivers': receivers,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exporters: pulumi.decodeInput(
        map['exporters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      processors: pulumi.decodeOptionalInput(
        map['processors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      receivers: pulumi.decodeInput(
        map['receivers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
