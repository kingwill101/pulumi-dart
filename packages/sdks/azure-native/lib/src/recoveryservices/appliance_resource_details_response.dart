// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the appliance resource.
class const ApplianceResourceDetailsResponse({
  /// A value indicating the total capacity of appliance resource.
  required final pulumi.Input<double> capacity,

  /// A value indicating the utilization percentage by gateway agent on appliance.
  required final pulumi.Input<double> processUtilization,

  /// A value indicating the status of appliance resource.
  required final pulumi.Input<String> status,

  /// A value indicating the total utilization percentage for all processes on the appliance.
  required final pulumi.Input<double> totalUtilization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': capacity,
      'processUtilization': processUtilization,
      'status': status,
      'totalUtilization': totalUtilization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeNumber),
      processUtilization: pulumi.decodeInput(
        map['processUtilization'],
        pulumi.decodeNumber,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      totalUtilization: pulumi.decodeInput(
        map['totalUtilization'],
        pulumi.decodeNumber,
      ),
    );
  }
}
