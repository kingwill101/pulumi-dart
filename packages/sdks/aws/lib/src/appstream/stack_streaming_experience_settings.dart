// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StackStreamingExperienceSettings({
  /// Preferred protocol that you want to use while streaming your application. Valid values are `TCP` and `UDP`.
  final pulumi.Input<String?>? preferredProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'preferredProtocol': ?preferredProtocol};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredProtocol: pulumi.decodeOptionalInput(
        map['preferredProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
