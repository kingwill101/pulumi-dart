// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A dashboard part metadata.
class const DashboardPartMetadataResponse({
  /// Inputs to dashboard part.
  final pulumi.Input<List<dynamic>?>? inputs,

  /// Settings of dashboard part.
  final pulumi.Input<Map<String, dynamic>?>? settings,

  /// The type of dashboard part.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs': ?inputs,
      'settings': ?settings,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
