// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dapr Component Resiliency Policy Timeout Policy Configuration.
class const DaprComponentResiliencyPolicyTimeoutPolicyConfigurationResponse({
  /// The optional response timeout in seconds
  final pulumi.Input<int?>? responseTimeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'responseTimeoutInSeconds': ?responseTimeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      responseTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['responseTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
