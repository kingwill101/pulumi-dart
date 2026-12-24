// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiAgentAnomalyDetectionScopeEncryptionSpec({
  /// Resource name of the Cloud KMS key used to protect the resource.
  /// Format: projects/{{project}}/locations/{{location}}/keyRings/{{key_ring}}/cryptoKeys/{{crypto_key}}.
  required final pulumi.Input<String> kmsKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyName': kmsKeyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeInput(map['kmsKeyName'], pulumi.decodeString),
    );
  }
}
