// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The compute isolation properties.
class ComputeIsolationPropertiesResponse {
  /// The flag indicates whether enable compute isolation or not.
  final pulumi.Input<bool?>? enableComputeIsolation;

  /// The host sku.
  final pulumi.Input<String?>? hostSku;

  /// Creates a new [ComputeIsolationPropertiesResponse].
  /// [enableComputeIsolation] The flag indicates whether enable compute isolation or not.
  /// [hostSku] The host sku.
  new({pulumi.Input<bool?>? enableComputeIsolation, this.hostSku})
    : enableComputeIsolation =
          enableComputeIsolation ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableComputeIsolation': ?enableComputeIsolation,
      'hostSku': ?hostSku,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableComputeIsolation: pulumi.decodeOptionalInput(
        map['enableComputeIsolation'],
        pulumi.decodeBool,
      ),
      hostSku: pulumi.decodeOptionalInput(map['hostSku'], pulumi.decodeString),
    );
  }
}
