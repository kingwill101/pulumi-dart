// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Static Site User ARM resource.
class const StaticSiteUserARMResourceResponse({
  /// The display name for the static site user.
  required final pulumi.Input<String> displayName,

  /// Resource Id.
  required final pulumi.Input<String> id,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Resource Name.
  required final pulumi.Input<String> name,

  /// The identity provider for the static site user.
  required final pulumi.Input<String> provider,

  /// The roles for the static site user, in free-form string format
  final pulumi.Input<String?>? roles,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// The user id for the static site user.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'id': id,
      'kind': ?kind,
      'name': name,
      'provider': provider,
      'roles': ?roles,
      'type': type,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
      roles: pulumi.decodeOptionalInput(map['roles'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
