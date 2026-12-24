// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HTTPGetAction describes an action based on HTTP Get requests.
class const HTTPGetActionResponse({
  /// Path to access on the HTTP server.
  final pulumi.Input<String?>? path,

  /// Scheme to use for connecting to the host. Defaults to HTTP.
  ///
  /// Possible enum values:
  /// - `"HTTP"` means that the scheme used will be http://
  /// - `"HTTPS"` means that the scheme used will be https://
  final pulumi.Input<String?>? scheme,

  /// The type of the action to take to perform the health check.
  /// Expected value is 'HTTPGetAction'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': ?path, 'scheme': ?scheme, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
