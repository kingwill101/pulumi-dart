// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdentitySourceConfigurationCognitoUserPoolConfigurationGroupConfiguration({
  /// Policy store entity type that you want to map your users' group claim to. For example, `MyCorp::UserGroup`. A group entity type is an entity that can have a user entity type as a member.
  required final pulumi.Input<String> groupEntityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupEntityType': groupEntityType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupEntityType: pulumi.decodeInput(
        map['groupEntityType'],
        pulumi.decodeString,
      ),
    );
  }
}
