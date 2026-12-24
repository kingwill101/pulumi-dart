// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of Open Telemetry metrics
class const MetricsConfigurationResponse({
  /// Open telemetry metrics destinations
  final pulumi.Input<List<String>?>? destinations,

  /// Boolean indicating if including keda metrics
  final pulumi.Input<bool?>? includeKeda,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': ?destinations,
      'includeKeda': ?includeKeda,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeKeda: pulumi.decodeOptionalInput(
        map['includeKeda'],
        pulumi.decodeBool,
      ),
    );
  }
}
