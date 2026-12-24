// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConfigurationShadowProductionVariantManagedInstanceScaling({
  /// Maximum number of instances that the endpoint can provision when it scales up to accommodate an increase in traffic.
  final pulumi.Input<int?>? maxInstanceCount,

  /// Minimum number of instances that the endpoint must retain when it scales down to accommodate a decrease in traffic.
  final pulumi.Input<int?>? minInstanceCount,

  /// Whether managed instance scaling is enabled. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxInstanceCount': ?maxInstanceCount,
      'minInstanceCount': ?minInstanceCount,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxInstanceCount: pulumi.decodeOptionalInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      minInstanceCount: pulumi.decodeOptionalInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
