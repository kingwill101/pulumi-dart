// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventEndpointRoutingConfigFailoverConfigPrimary({
  /// The ARN of the health check used by the endpoint to determine whether failover is triggered.
  final pulumi.Input<String?>? healthCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'healthCheck': ?healthCheck};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheck: pulumi.decodeOptionalInput(
        map['healthCheck'],
        pulumi.decodeString,
      ),
    );
  }
}
