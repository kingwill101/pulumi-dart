// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SharedAccessAuthorizationRule properties.
class const SharedAccessAuthorizationRulePropertiesResponse({
  /// Gets a string that describes the claim type
  required final pulumi.Input<String> claimType,

  /// Gets a string that describes the claim value
  required final pulumi.Input<String> claimValue,

  /// Gets the created time for this rule
  required final pulumi.Input<String> createdTime,

  /// Gets a string that describes the authorization rule.
  required final pulumi.Input<String> keyName,

  /// Gets the last modified time for this rule
  required final pulumi.Input<String> modifiedTime,

  /// Gets a base64-encoded 256-bit primary key for signing and
  /// validating the SAS token.
  final pulumi.Input<String?>? primaryKey,

  /// Gets the revision number for the rule
  required final pulumi.Input<int> revision,

  /// Gets or sets the rights associated with the rule.
  required final pulumi.Input<List<String>> rights,

  /// Gets a base64-encoded 256-bit primary key for signing and
  /// validating the SAS token.
  final pulumi.Input<String?>? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimType': claimType,
      'claimValue': claimValue,
      'createdTime': createdTime,
      'keyName': keyName,
      'modifiedTime': modifiedTime,
      'primaryKey': ?primaryKey,
      'revision': revision,
      'rights': rights,
      'secondaryKey': ?secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimType: pulumi.decodeInput(map['claimType'], pulumi.decodeString),
      claimValue: pulumi.decodeInput(map['claimValue'], pulumi.decodeString),
      createdTime: pulumi.decodeInput(map['createdTime'], pulumi.decodeString),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      modifiedTime: pulumi.decodeInput(
        map['modifiedTime'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeInt),
      rights: pulumi.decodeInput(
        map['rights'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
