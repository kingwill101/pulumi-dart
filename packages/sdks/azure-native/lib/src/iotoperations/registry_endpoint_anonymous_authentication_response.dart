// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Anonymous authentication
class const RegistryEndpointAnonymousAuthenticationResponse({
  /// Anonymous authentication properties
  required final pulumi.Input<dynamic> anonymousSettings,

  /// The authentication method.
  /// Expected value is 'Anonymous'.
  required final pulumi.Input<String> method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anonymousSettings': anonymousSettings,
      'method': method,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anonymousSettings: pulumi.decodeInput(
        map['anonymousSettings'],
        (value) => value,
      ),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
    );
  }
}
