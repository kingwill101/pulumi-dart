// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_sli.dart';
import 'request_based_sli.dart';
import 'windows_based_sli.dart';

/// A Service-Level Indicator (SLI) describes the "performance" of a service. For some services, the SLI is well-defined. In such cases, the SLI can be described easily by referencing the well-known SLI and providing the needed parameters. Alternatively, a "custom" SLI can be defined with a query to the underlying metric store. An SLI is defined to be good_service / total_service over any queried time interval. The value of performance always falls into the range 0 &lt;= performance &lt;= 1. A custom SLI describes how to compute this ratio, whether this is by dividing values from a pair of time series, cutting a Distribution into good and bad counts, or counting time windows in which the service complies with a criterion. For separation of concerns, a single Service-Level Indicator measures performance for only one aspect of service quality, such as fraction of successful queries or fast-enough queries.
class const ServiceLevelIndicator({
  /// Basic SLI on a well-known service type.
  final pulumi.Input<BasicSli?>? basicSli,

  /// Request-based SLIs
  final pulumi.Input<RequestBasedSli?>? requestBased,

  /// Windows-based SLIs
  final pulumi.Input<WindowsBasedSli?>? windowsBased,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicSli':
          ?pulumi.Input.mapOptionalInputValue<BasicSli, Map<String, dynamic>>(
            basicSli,
            (value) => value.toMap(),
          ),
      'requestBased':
          ?pulumi.Input.mapOptionalInputValue<
            RequestBasedSli,
            Map<String, dynamic>
          >(requestBased, (value) => value.toMap()),
      'windowsBased':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsBasedSli,
            Map<String, dynamic>
          >(windowsBased, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicSli: pulumi.decodeOptionalObjectInput(
        map['basicSli'],
        BasicSli.fromMap,
      ),
      requestBased: pulumi.decodeOptionalObjectInput(
        map['requestBased'],
        RequestBasedSli.fromMap,
      ),
      windowsBased: pulumi.decodeOptionalObjectInput(
        map['windowsBased'],
        WindowsBasedSli.fromMap,
      ),
    );
  }
}
