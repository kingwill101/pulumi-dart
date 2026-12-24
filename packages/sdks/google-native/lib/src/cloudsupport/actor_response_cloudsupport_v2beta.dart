// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An object containing information about the effective user and authenticated principal responsible for an action.
class const ActorResponseCloudsupportV2beta({
  /// The name to display for the actor. If not provided, it is inferred from credentials supplied during case creation. When an email is provided, a display name must also be provided. This will be obfuscated if the user is a Google Support agent.
  required final pulumi.Input<String> displayName,

  /// The email address of the actor. If not provided, it is inferred from credentials supplied during case creation. If the authenticated principal does not have an email address, one must be provided. When a name is provided, an email must also be provided. This will be obfuscated if the user is a Google Support agent.
  required final pulumi.Input<String> email,

  /// Whether the actor is a Google support actor.
  required final pulumi.Input<bool> googleSupport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'email': email,
      'googleSupport': googleSupport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      googleSupport: pulumi.decodeInput(
        map['googleSupport'],
        pulumi.decodeBool,
      ),
    );
  }
}
