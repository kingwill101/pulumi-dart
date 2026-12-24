// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigFileDeploymentmanagerV2beta({
  /// The contents of the file.
  final pulumi.Input<String?>? content,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': ?content};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
    );
  }
}
