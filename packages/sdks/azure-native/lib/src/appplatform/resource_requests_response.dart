// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment resource request payload
class const ResourceRequestsResponse({
  /// Required CPU. 1 core can be represented by 1 or 1000m. This should be 500m or 1 for Basic tier, and {500m, 1, 2, 3, 4} for Standard tier.
  final pulumi.Input<String?>? cpu,

  /// Required memory. 1 GB can be represented by 1Gi or 1024Mi. This should be {512Mi, 1Gi, 2Gi} for Basic tier, and {512Mi, 1Gi, 2Gi, ..., 8Gi} for Standard tier.
  final pulumi.Input<String?>? memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': ?cpu, 'memory': ?memory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
    );
  }
}
