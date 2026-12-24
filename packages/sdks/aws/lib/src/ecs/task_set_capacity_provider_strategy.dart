// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskSetCapacityProviderStrategy({
  /// Number of tasks, at a minimum, to run on the specified capacity provider. Only one capacity provider in a capacity provider strategy can have a base defined.
  final pulumi.Input<int?>? base,

  /// Short name or full ARN of the capacity provider.
  required final pulumi.Input<String> capacityProvider,

  /// Relative percentage of the total number of launched tasks that should use the specified capacity provider.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'base': ?base,
      'capacityProvider': capacityProvider,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      base: pulumi.decodeOptionalInput(map['base'], pulumi.decodeInt),
      capacityProvider: pulumi.decodeInput(
        map['capacityProvider'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
