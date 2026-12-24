// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RemoteConfigRemoteConfigVersionUpdateUser({
  /// (Output)
  /// Email address.
  final pulumi.Input<String?>? email,

  /// (Output)
  /// Image URL.
  final pulumi.Input<String?>? imageUrl,

  /// (Output)
  /// Display name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'imageUrl': ?imageUrl,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      imageUrl: pulumi.decodeOptionalInput(
        map['imageUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
