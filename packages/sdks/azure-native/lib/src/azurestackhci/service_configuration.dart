// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service configuration details
class const ServiceConfiguration({
  /// The port on which service is enabled.
  required final pulumi.Input<double> port,

  /// Name of the service.
  required final pulumi.Input<dynamic> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port, 'serviceName': serviceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeNumber),
      serviceName: pulumi.decodeInput(map['serviceName'], (value) => value),
    );
  }
}
