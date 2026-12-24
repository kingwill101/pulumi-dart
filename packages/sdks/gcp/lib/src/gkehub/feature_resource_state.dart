// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureResourceState({
  /// (Output)
  /// Whether this Feature has outstanding resources that need to be cleaned up before it can be disabled.
  final pulumi.Input<bool?>? hasResources,

  /// (Output)
  /// Output only. The "running state" of the Feature in this Hub.
  /// Structure is documented below.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hasResources': ?hasResources, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hasResources: pulumi.decodeOptionalInput(
        map['hasResources'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
