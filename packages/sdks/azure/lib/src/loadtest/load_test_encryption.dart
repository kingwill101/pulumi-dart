// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_test_encryption_identity.dart';

class const LoadTestEncryption({
  /// An `identity` block as defined below. Changing this forces a new Load Test to be created.
  required final pulumi.Input<LoadTestEncryptionIdentity> identity,

  /// The URI specifying the Key vault and key to be used to encrypt data in this resource. The URI should include the key version. Changing this forces a new Load Test to be created.
  required final pulumi.Input<String> keyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          pulumi.Input.mapInputValue<
            LoadTestEncryptionIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyUrl': keyUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeObjectInput(
        map['identity'],
        LoadTestEncryptionIdentity.fromMap,
      ),
      keyUrl: pulumi.decodeInput(map['keyUrl'], pulumi.decodeString),
    );
  }
}
