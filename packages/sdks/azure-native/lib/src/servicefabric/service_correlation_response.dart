// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Creates a particular correlation between services.
class const ServiceCorrelationResponse({
  /// The ServiceCorrelationScheme which describes the relationship between this service and the service specified via ServiceName.
  required final pulumi.Input<String> scheme,

  /// The Arm Resource ID of the service that the correlation relationship is established with.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scheme': scheme, 'serviceName': serviceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
