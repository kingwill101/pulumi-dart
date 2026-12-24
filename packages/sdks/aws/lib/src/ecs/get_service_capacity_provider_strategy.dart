// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceCapacityProviderStrategy({
  /// Number of tasks using the specified capacity provider
  required final pulumi.Input<int> base,

  /// Name of the capacity provider
  required final pulumi.Input<String> capacityProvider,

  /// Relative percentage of total tasks to launch
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'base': base,
      'capacityProvider': capacityProvider,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      base: pulumi.decodeInput(map['base'], pulumi.decodeInt),
      capacityProvider: pulumi.decodeInput(
        map['capacityProvider'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
