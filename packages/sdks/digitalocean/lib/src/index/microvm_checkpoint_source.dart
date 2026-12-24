// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microvm_checkpoint_source_registry_credential.dart';

class const MicrovmCheckpointSource({
  /// The OCI reference of the image. Changing this forces a new checkpoint.
  required final pulumi.Input<String> ociRef,

  /// The login for a private image in a registry other than DigitalOcean Container Registry. It is used for the one image pull and is never returned by the API, so changing it does not replace the checkpoint and an imported checkpoint has none.
  final pulumi.Input<MicrovmCheckpointSourceRegistryCredential?>?
  registryCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ociRef': ociRef,
      'registryCredential':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmCheckpointSourceRegistryCredential,
            Map<String, dynamic>
          >(registryCredential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ociRef: pulumi.decodeInput(map['ociRef'], pulumi.decodeString),
      registryCredential: pulumi.decodeOptionalObjectInput(
        map['registryCredential'],
        MicrovmCheckpointSourceRegistryCredential.fromMap,
      ),
    );
  }
}
