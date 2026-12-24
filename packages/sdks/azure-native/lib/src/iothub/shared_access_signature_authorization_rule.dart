// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_rights.dart';

/// The properties of an IoT hub shared access policy.
class const SharedAccessSignatureAuthorizationRule({
  /// The name of the shared access policy.
  required final pulumi.Input<String> keyName,

  /// The primary key.
  final pulumi.Input<String?>? primaryKey,

  /// The permissions assigned to the shared access policy.
  required final pulumi.Input<AccessRights> rights,

  /// The secondary key.
  final pulumi.Input<String?>? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'primaryKey': ?primaryKey,
      'rights': pulumi.Input.mapInputValue<AccessRights, String>(
        rights,
        (value) => value.wireValue,
      ),
      'secondaryKey': ?secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      rights: pulumi.decodeEnumInput(map['rights'], AccessRights.fromValue),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
