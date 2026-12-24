// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An Elastic SAN volume from Microsoft.ElasticSan provider
class const ElasticSanVolumeResponse({
  /// Azure resource ID of the Elastic SAN Volume
  required final pulumi.Input<String> targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetId': targetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}
