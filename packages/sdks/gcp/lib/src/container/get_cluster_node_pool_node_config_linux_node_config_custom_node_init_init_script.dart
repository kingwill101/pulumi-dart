// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript({
  /// The Secret Manager secret URI of the init script.
  required final pulumi.Input<String> gcpSecretManagerSecretUri,

  /// The GCS generation of the init script.
  required final pulumi.Input<int> gcsGeneration,

  /// The GCS URI of the init script.
  required final pulumi.Input<String> gcsUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpSecretManagerSecretUri': gcpSecretManagerSecretUri,
      'gcsGeneration': gcsGeneration,
      'gcsUri': gcsUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpSecretManagerSecretUri: pulumi.decodeInput(
        map['gcpSecretManagerSecretUri'],
        pulumi.decodeString,
      ),
      gcsGeneration: pulumi.decodeInput(map['gcsGeneration'], pulumi.decodeInt),
      gcsUri: pulumi.decodeInput(map['gcsUri'], pulumi.decodeString),
    );
  }
}
