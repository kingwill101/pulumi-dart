// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An XML configuration specification for a WebTest.
class const WebTestPropertiesConfigurationResponse({
  /// The XML specification of a WebTest to run against an application.
  final pulumi.Input<String?>? webTest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'webTest': ?webTest};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      webTest: pulumi.decodeOptionalInput(map['webTest'], pulumi.decodeString),
    );
  }
}
