// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClientKey({
  /// URI for the Secret Manager secret that hosts the private key.
  final pulumi.Input<String?>? gcpSecretManagerSecretUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpSecretManagerSecretUri': ?gcpSecretManagerSecretUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpSecretManagerSecretUri: pulumi.decodeOptionalInput(
        map['gcpSecretManagerSecretUri'],
        pulumi.decodeString,
      ),
    );
  }
}
