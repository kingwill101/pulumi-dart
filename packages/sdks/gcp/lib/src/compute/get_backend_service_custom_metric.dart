// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackendServiceCustomMetric({
  /// If true, the metric data is not used for load balancing.
  required final pulumi.Input<bool> dryRun,

  /// The name of the Backend Service.
  ///
  /// - - -
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dryRun': dryRun, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dryRun: pulumi.decodeInput(map['dryRun'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
