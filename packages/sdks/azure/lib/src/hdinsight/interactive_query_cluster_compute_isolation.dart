// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterComputeIsolation({
  /// This field indicates whether enable compute isolation or not. Possible values are `true` or `false`.
  final pulumi.Input<bool?>? computeIsolationEnabled,

  /// The name of the host SKU.
  final pulumi.Input<String?>? hostSku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeIsolationEnabled': ?computeIsolationEnabled,
      'hostSku': ?hostSku,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeIsolationEnabled: pulumi.decodeOptionalInput(
        map['computeIsolationEnabled'],
        pulumi.decodeBool,
      ),
      hostSku: pulumi.decodeOptionalInput(map['hostSku'], pulumi.decodeString),
    );
  }
}
