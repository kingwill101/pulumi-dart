// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServerlessEndpointStatus.
class const GetServerlessEndpointStatusResult({
  /// The model-specific metrics from the backing inference endpoint.
  final Map<String, String>? metrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metrics': ?metrics};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metrics: pulumi.decodeOptional(
        map['metrics'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
