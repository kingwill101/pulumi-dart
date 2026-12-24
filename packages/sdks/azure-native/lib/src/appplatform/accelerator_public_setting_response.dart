// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Auth setting for public url.
class const AcceleratorPublicSettingResponse({
  /// The type of the auth setting.
  /// Expected value is 'Public'.
  required final pulumi.Input<String> authType,

  /// Resource Id of CA certificate for https URL of Git repository.
  final pulumi.Input<String?>? caCertResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': authType,
      'caCertResourceId': ?caCertResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      caCertResourceId: pulumi.decodeOptionalInput(
        map['caCertResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
