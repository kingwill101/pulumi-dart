// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDeploymentStrategyOptions({
  /// Deployment strategy for the domain. Valid values: `Default` and `CapacityOptimized`.
  required final pulumi.Input<String> deploymentStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deploymentStrategy': deploymentStrategy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStrategy: pulumi.decodeInput(
        map['deploymentStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
