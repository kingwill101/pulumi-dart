// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackendServiceBackendCustomMetric({
  /// If true, the metric data is collected and reported to Cloud
  /// Monitoring, but is not used for load balancing.
  required final pulumi.Input<bool> dryRun,

  /// Optional parameter to define a target utilization for the Custom Metrics
  /// balancing mode. The valid range is &lt;code&gt;[0.0, 1.0]&lt;/code&gt;.
  required final pulumi.Input<double> maxUtilization,

  /// The name of the Backend Service.
  ///
  /// - - -
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dryRun': dryRun,
      'maxUtilization': maxUtilization,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dryRun: pulumi.decodeInput(map['dryRun'], pulumi.decodeBool),
      maxUtilization: pulumi.decodeInput(
        map['maxUtilization'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
