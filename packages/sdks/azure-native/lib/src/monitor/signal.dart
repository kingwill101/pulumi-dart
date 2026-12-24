// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signal_source.dart';

/// Represents a signal model used in SLI calculations.
class const Signal({
  /// Mathematical formula used to combine multiple metrics.
  required final pulumi.Input<String> signalFormula,

  /// Sources of metrics used for SLIs.
  required final pulumi.Input<List<SignalSource>> signalSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signalFormula': signalFormula,
      'signalSources':
          pulumi.Input.mapInputValue<
            List<SignalSource>,
            List<Map<String, dynamic>>
          >(
            signalSources,
            (value) =>
                pulumi.Input.encodeList<SignalSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signalFormula: pulumi.decodeInput(
        map['signalFormula'],
        pulumi.decodeString,
      ),
      signalSources: pulumi.decodeInput(
        map['signalSources'],
        (value) => pulumi.decodeObjectList(value, SignalSource.fromMap),
      ),
    );
  }
}
