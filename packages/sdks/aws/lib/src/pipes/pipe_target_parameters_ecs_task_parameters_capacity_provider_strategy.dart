// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersEcsTaskParametersCapacityProviderStrategy({
  /// Base value designates how many tasks, at a minimum, to run on the specified capacity provider. Only one capacity provider in a capacity provider strategy can have a base defined. If no value is specified, the default value of 0 is used. Maximum value of 100,000.
  final pulumi.Input<int?>? base,

  /// Short name of the capacity provider. Maximum value of 255.
  required final pulumi.Input<String> capacityProvider,

  /// Weight value designates the relative percentage of the total number of tasks launched that should use the specified capacity provider. The weight value is taken into consideration after the base value, if defined, is satisfied. Maximum value of 1,000.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'base': ?base,
      'capacityProvider': capacityProvider,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      base: pulumi.decodeOptionalInput(map['base'], pulumi.decodeInt),
      capacityProvider: pulumi.decodeInput(
        map['capacityProvider'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
