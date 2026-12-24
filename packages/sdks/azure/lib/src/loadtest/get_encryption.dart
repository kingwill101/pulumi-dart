// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_encryption_identity.dart';

class const GetEncryption({
  /// An `identity` block as defined below.
  required final pulumi.Input<List<GetEncryptionIdentity>> identities,

  /// The URI specifying the Key vault and key to be used to encrypt data in this resource.
  required final pulumi.Input<String> keyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identities':
          pulumi.Input.mapInputValue<
            List<GetEncryptionIdentity>,
            List<Map<String, dynamic>>
          >(
            identities,
            (value) =>
                pulumi.Input.encodeList<
                  GetEncryptionIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyUrl': keyUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identities: pulumi.decodeInput(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetEncryptionIdentity.fromMap),
      ),
      keyUrl: pulumi.decodeInput(map['keyUrl'], pulumi.decodeString),
    );
  }
}
