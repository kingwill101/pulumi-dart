// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEnvironmentConfigWorkloadsConfigWebServer({
  /// CPU request and limit for Airflow web server.
  required final pulumi.Input<double> cpu,

  /// Memory (GB) request and limit for Airflow web server.
  required final pulumi.Input<double> memoryGb,

  /// Storage (GB) request and limit for Airflow web server.
  required final pulumi.Input<double> storageGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'memoryGb': memoryGb,
      'storageGb': storageGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      memoryGb: pulumi.decodeInput(map['memoryGb'], pulumi.decodeNumber),
      storageGb: pulumi.decodeInput(map['storageGb'], pulumi.decodeNumber),
    );
  }
}
