// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationSinglePageApplication({
  /// A set of URLs where user tokens are sent for sign-in, or the redirect URIs where OAuth 2.0 authorization codes and access tokens are sent. Must be a valid `https` URL.
  final pulumi.Input<List<String>?>? redirectUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'redirectUris': ?redirectUris};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirectUris: pulumi.decodeOptionalInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
