// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of Open Telemetry traces
class const TracesConfigurationResponse({
  /// Open telemetry traces destinations
  final pulumi.Input<List<String>?>? destinations,

  /// Boolean indicating if including dapr traces
  final pulumi.Input<bool?>? includeDapr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': ?destinations,
      'includeDapr': ?includeDapr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeDapr: pulumi.decodeOptionalInput(
        map['includeDapr'],
        pulumi.decodeBool,
      ),
    );
  }
}
