// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_execution_spec_trigger.dart';

class const DatascanExecutionSpec({
  /// The unnested field (of type Date or Timestamp) that contains values which monotonically increase over time. If not specified, a data scan will run for all data in the table.
  final pulumi.Input<String?>? field,

  /// Spec related to how often and when a scan should be triggered.
  /// Structure is documented below.
  required final pulumi.Input<DatascanExecutionSpecTrigger> trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field': ?field,
      'trigger':
          pulumi.Input.mapInputValue<
            DatascanExecutionSpecTrigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        DatascanExecutionSpecTrigger.fromMap,
      ),
    );
  }
}
