// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdentitySourceConfigurationOpenIdConnectConfigurationGroupConfiguration({
  /// Token claim that you want Verified Permissions to interpret as group membership. For example, `groups`.
  required final pulumi.Input<String> groupClaim,

  /// Policy store entity type that you want to map your users' group claim to. For example, `MyCorp::UserGroup`. A group entity type is an entity that can have a user entity type as a member.
  required final pulumi.Input<String> groupEntityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupClaim': groupClaim,
      'groupEntityType': groupEntityType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupClaim: pulumi.decodeInput(map['groupClaim'], pulumi.decodeString),
      groupEntityType: pulumi.decodeInput(
        map['groupEntityType'],
        pulumi.decodeString,
      ),
    );
  }
}
