// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// API connection properties
class const ApiConnectionTestLinkResponse({
  /// HTTP Method
  final pulumi.Input<String?>? method,

  /// Test link request URI
  final pulumi.Input<String?>? requestUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'method': ?method, 'requestUri': ?requestUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      requestUri: pulumi.decodeOptionalInput(
        map['requestUri'],
        pulumi.decodeString,
      ),
    );
  }
}
