// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFeatureResourceState({
  /// Whether this Feature has outstanding resources that need to be cleaned up before it can be disabled.
  required final pulumi.Input<bool> hasResources,

  /// The current state of the Feature resource in the Hub API.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hasResources': hasResources, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hasResources: pulumi.decodeInput(map['hasResources'], pulumi.decodeBool),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
