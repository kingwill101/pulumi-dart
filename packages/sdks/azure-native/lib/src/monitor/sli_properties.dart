// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signal.dart';
import 'window_uptime_criteria.dart';

/// Defines the properties of an SLI.
class const SliProperties({
  /// Represents good signals used in request-based SLI calculations.
  final pulumi.Input<Signal?>? goodSignals,

  /// Signals used for window-based SLI calculations.
  final pulumi.Input<Signal?>? signals,

  /// Represents total signals used in request-based SLI calculations.
  final pulumi.Input<Signal?>? totalSignals,

  /// Defines the uptime criteria for window-based SLIs.
  final pulumi.Input<WindowUptimeCriteria?>? windowUptimeCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goodSignals':
          ?pulumi.Input.mapOptionalInputValue<Signal, Map<String, dynamic>>(
            goodSignals,
            (value) => value.toMap(),
          ),
      'signals':
          ?pulumi.Input.mapOptionalInputValue<Signal, Map<String, dynamic>>(
            signals,
            (value) => value.toMap(),
          ),
      'totalSignals':
          ?pulumi.Input.mapOptionalInputValue<Signal, Map<String, dynamic>>(
            totalSignals,
            (value) => value.toMap(),
          ),
      'windowUptimeCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            WindowUptimeCriteria,
            Map<String, dynamic>
          >(windowUptimeCriteria, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goodSignals: pulumi.decodeOptionalObjectInput(
        map['goodSignals'],
        Signal.fromMap,
      ),
      signals: pulumi.decodeOptionalObjectInput(map['signals'], Signal.fromMap),
      totalSignals: pulumi.decodeOptionalObjectInput(
        map['totalSignals'],
        Signal.fromMap,
      ),
      windowUptimeCriteria: pulumi.decodeOptionalObjectInput(
        map['windowUptimeCriteria'],
        WindowUptimeCriteria.fromMap,
      ),
    );
  }
}
