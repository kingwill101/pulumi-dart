// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies a metric to load balance a service during runtime.
class const ServiceLoadMetricResponse({
  /// Used only for Stateless services. The default amount of load, as a number, that this service creates for this metric.
  final pulumi.Input<int?>? defaultLoad,

  /// The name of the metric. If the service chooses to report load during runtime, the load metric name should match the name that is specified in Name exactly. Note that metric names are case sensitive.
  required final pulumi.Input<String> name,

  /// Used only for Stateful services. The default amount of load, as a number, that this service creates for this metric when it is a Primary replica.
  final pulumi.Input<int?>? primaryDefaultLoad,

  /// Used only for Stateful services. The default amount of load, as a number, that this service creates for this metric when it is a Secondary replica.
  final pulumi.Input<int?>? secondaryDefaultLoad,

  /// The service load metric relative weight, compared to other metrics configured for this service, as a number.
  final pulumi.Input<String?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLoad': ?defaultLoad,
      'name': name,
      'primaryDefaultLoad': ?primaryDefaultLoad,
      'secondaryDefaultLoad': ?secondaryDefaultLoad,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLoad: pulumi.decodeOptionalInput(
        map['defaultLoad'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primaryDefaultLoad: pulumi.decodeOptionalInput(
        map['primaryDefaultLoad'],
        pulumi.decodeInt,
      ),
      secondaryDefaultLoad: pulumi.decodeOptionalInput(
        map['secondaryDefaultLoad'],
        pulumi.decodeInt,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeString),
    );
  }
}
