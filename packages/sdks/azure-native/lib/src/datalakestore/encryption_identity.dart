// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_identity_type.dart';

/// The encryption identity properties.
class const EncryptionIdentity({
  /// The type of encryption being used. Currently the only supported type is 'SystemAssigned'.
  required final pulumi.Input<EncryptionIdentityType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': pulumi.Input.mapInputValue<EncryptionIdentityType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumInput(
        map['type'],
        EncryptionIdentityType.fromValue,
      ),
    );
  }
}
