// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU (Stock Keeping Unit) assigned to this durable task scheduler
class const SchedulerSkuResponse({
  /// The SKU capacity. This allows scale out/in for the resource and impacts zone redundancy
  final pulumi.Input<int?>? capacity,

  /// The name of the SKU
  required final pulumi.Input<String> name,

  /// Indicates whether the current SKU configuration is zone redundant
  required final pulumi.Input<String> redundancyState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'name': name,
      'redundancyState': redundancyState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      redundancyState: pulumi.decodeInput(
        map['redundancyState'],
        pulumi.decodeString,
      ),
    );
  }
}
