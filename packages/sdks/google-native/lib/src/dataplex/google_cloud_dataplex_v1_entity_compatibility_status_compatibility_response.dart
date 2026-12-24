// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides compatibility information for a specific metadata store.
class const GoogleCloudDataplexV1EntityCompatibilityStatusCompatibilityResponse({
  /// Whether the entity is compatible and can be represented in the metadata store.
  required final pulumi.Input<bool> compatible,

  /// Provides additional detail if the entity is incompatible with the metadata store.
  required final pulumi.Input<String> reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'compatible': compatible, 'reason': reason};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compatible: pulumi.decodeInput(map['compatible'], pulumi.decodeBool),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
    );
  }
}
