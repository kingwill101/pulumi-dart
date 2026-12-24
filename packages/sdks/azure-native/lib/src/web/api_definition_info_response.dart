// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the formal API definition for the app.
class const ApiDefinitionInfoResponse({
  /// The URL of the API definition.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
