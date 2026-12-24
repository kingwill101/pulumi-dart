// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application Gateway autoscale configuration.
class const ApplicationGatewayAutoscaleConfigurationResponse({
  /// Upper bound on number of Application Gateway capacity.
  final pulumi.Input<int?>? maxCapacity,

  /// Lower bound on number of Application Gateway capacity.
  required final pulumi.Input<int> minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': ?maxCapacity,
      'minCapacity': minCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeInt,
      ),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeInt),
    );
  }
}
