// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceLbPoliciesIsolationConfig({
  /// (Optional, Beta)
  /// The isolation granularity of the load balancer.
  /// Possible values are: `ISOLATION_GRANULARITY_UNSPECIFIED`, `REGION`.
  final pulumi.Input<String?>? isolationGranularity,

  /// (Optional, Beta)
  /// The isolation mode of the load balancer.
  /// Default value is `NEAREST`.
  /// Possible values are: `ISOLATION_MODE_UNSPECIFIED`, `NEAREST`, `STRICT`.
  final pulumi.Input<String?>? isolationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isolationGranularity': ?isolationGranularity,
      'isolationMode': ?isolationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isolationGranularity: pulumi.decodeOptionalInput(
        map['isolationGranularity'],
        pulumi.decodeString,
      ),
      isolationMode: pulumi.decodeOptionalInput(
        map['isolationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
