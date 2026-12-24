// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signal_response.dart';
import 'window_uptime_criteria_response.dart';

/// Defines the properties of an SLI.
class const SliPropertiesResponse({
  /// Represents good signals used in request-based SLI calculations.
  final pulumi.Input<SignalResponse?>? goodSignals,

  /// Signals used for window-based SLI calculations.
  final pulumi.Input<SignalResponse?>? signals,

  /// Represents total signals used in request-based SLI calculations.
  final pulumi.Input<SignalResponse?>? totalSignals,

  /// Defines the uptime criteria for window-based SLIs.
  final pulumi.Input<WindowUptimeCriteriaResponse?>? windowUptimeCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goodSignals':
          ?pulumi.Input.mapOptionalInputValue<
            SignalResponse,
            Map<String, dynamic>
          >(goodSignals, (value) => value.toMap()),
      'signals':
          ?pulumi.Input.mapOptionalInputValue<
            SignalResponse,
            Map<String, dynamic>
          >(signals, (value) => value.toMap()),
      'totalSignals':
          ?pulumi.Input.mapOptionalInputValue<
            SignalResponse,
            Map<String, dynamic>
          >(totalSignals, (value) => value.toMap()),
      'windowUptimeCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            WindowUptimeCriteriaResponse,
            Map<String, dynamic>
          >(windowUptimeCriteria, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goodSignals: pulumi.decodeOptionalObjectInput(
        map['goodSignals'],
        SignalResponse.fromMap,
      ),
      signals: pulumi.decodeOptionalObjectInput(
        map['signals'],
        SignalResponse.fromMap,
      ),
      totalSignals: pulumi.decodeOptionalObjectInput(
        map['totalSignals'],
        SignalResponse.fromMap,
      ),
      windowUptimeCriteria: pulumi.decodeOptionalObjectInput(
        map['windowUptimeCriteria'],
        WindowUptimeCriteriaResponse.fromMap,
      ),
    );
  }
}
