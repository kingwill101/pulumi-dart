// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Auth setting for basic auth.
class const AcceleratorBasicAuthSettingResponse({
  /// The type of the auth setting.
  /// Expected value is 'BasicAuth'.
  required final pulumi.Input<String> authType,

  /// Resource Id of CA certificate for https URL of Git repository.
  final pulumi.Input<String?>? caCertResourceId,

  /// Username of git repository basic auth.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': authType,
      'caCertResourceId': ?caCertResourceId,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      caCertResourceId: pulumi.decodeOptionalInput(
        map['caCertResourceId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
