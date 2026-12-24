// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_encryption_state_container_v1beta1.dart';

/// Configuration of etcd encryption.
class const DatabaseEncryptionContainerV1beta1({
  /// Name of CloudKMS key to use for the encryption of secrets in etcd. Ex. projects/my-project/locations/global/keyRings/my-ring/cryptoKeys/my-key
  final pulumi.Input<String?>? keyName,

  /// The desired state of etcd encryption.
  final pulumi.Input<DatabaseEncryptionStateContainerV1beta1?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseEncryptionStateContainerV1beta1,
            String
          >(state, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        DatabaseEncryptionStateContainerV1beta1.fromValue,
      ),
    );
  }
}
