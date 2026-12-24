// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Group contract Properties.
class const GroupContractPropertiesResponse({
  /// true if the group is one of the three system groups (Administrators, Developers, or Guests); otherwise false.
  required final pulumi.Input<bool> builtIn,

  /// Group description. Can contain HTML formatting tags.
  final pulumi.Input<String?>? description,

  /// Group name.
  required final pulumi.Input<String> displayName,

  /// For external groups, this property contains the id of the group from the external identity provider, e.g. for Azure Active Directory `aad://&lt;tenant&gt;.onmicrosoft.com/groups/&lt;group object id&gt;`; otherwise the value is null.
  final pulumi.Input<String?>? externalId,

  /// Group type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtIn': builtIn,
      'description': ?description,
      'displayName': displayName,
      'externalId': ?externalId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtIn: pulumi.decodeInput(map['builtIn'], pulumi.decodeBool),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
