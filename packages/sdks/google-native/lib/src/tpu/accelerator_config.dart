// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_type.dart';

/// A TPU accelerator configuration.
class const AcceleratorConfig({
  /// Topology of TPU in chips.
  required final pulumi.Input<String> topology,

  /// Type of TPU.
  required final pulumi.Input<AcceleratorConfigType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'topology': topology,
      'type': pulumi.Input.mapInputValue<AcceleratorConfigType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topology: pulumi.decodeInput(map['topology'], pulumi.decodeString),
      type: pulumi.decodeEnumInput(
        map['type'],
        AcceleratorConfigType.fromValue,
      ),
    );
  }
}
