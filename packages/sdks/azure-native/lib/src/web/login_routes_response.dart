// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The routes that specify the endpoints used for login and logout requests.
class const LoginRoutesResponse({
  /// The endpoint at which a logout request should be made.
  final pulumi.Input<String?>? logoutEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logoutEndpoint': ?logoutEndpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logoutEndpoint: pulumi.decodeOptionalInput(
        map['logoutEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
