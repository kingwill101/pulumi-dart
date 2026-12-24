// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to sinks in DiagnosticsDescription.
class const DiagnosticsRefResponse({
  /// Status of whether or not sinks are enabled.
  final pulumi.Input<bool?>? enabled,

  /// List of sinks to be used if enabled. References the list of sinks in DiagnosticsDescription.
  final pulumi.Input<List<String>?>? sinkRefs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'sinkRefs': ?sinkRefs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      sinkRefs: pulumi.decodeOptionalInput(
        map['sinkRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
