// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets the number of 'Always Ready' instances for a function group or a specific function.
class const FunctionsAlwaysReadyConfigResponse({
  /// Sets the number of 'Always Ready' instances for a given function group or a specific function. For additional information see https://aka.ms/flexconsumption/alwaysready.
  final pulumi.Input<int?>? instanceCount,

  /// Either a function group or a function name is required. For additional information see https://aka.ms/flexconsumption/alwaysready.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceCount': ?instanceCount, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
