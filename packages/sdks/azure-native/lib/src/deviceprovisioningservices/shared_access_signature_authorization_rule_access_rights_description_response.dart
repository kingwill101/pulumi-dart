// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of the shared access key.
class const SharedAccessSignatureAuthorizationRuleAccessRightsDescriptionResponse({
  /// Name of the key.
  required final pulumi.Input<String> keyName,

  /// Primary SAS key value.
  final pulumi.Input<String?>? primaryKey,

  /// Rights that this key has.
  required final pulumi.Input<String> rights,

  /// Secondary SAS key value.
  final pulumi.Input<String?>? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'primaryKey': ?primaryKey,
      'rights': rights,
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
      rights: pulumi.decodeInput(map['rights'], pulumi.decodeString),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
