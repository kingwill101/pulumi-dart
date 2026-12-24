// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// FeatureResourceState describes the state of a Feature *resource* in the GkeHub API. See `FeatureState` for the "running state" of the Feature in the Hub and across Memberships.
class const FeatureResourceStateResponseGkehubV1alpha({
  /// The current state of the Feature resource in the Hub API.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(state: pulumi.decodeInput(map['state'], pulumi.decodeString));
  }
}
