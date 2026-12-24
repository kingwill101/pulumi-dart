// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelVersion({
  /// Major version of the model
  final pulumi.Input<int?>? major,

  /// Minor version of the model
  final pulumi.Input<int?>? minor,

  /// Patch version of the model
  final pulumi.Input<int?>? patch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'major': ?major, 'minor': ?minor, 'patch': ?patch};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      major: pulumi.decodeOptionalInput(map['major'], pulumi.decodeInt),
      minor: pulumi.decodeOptionalInput(map['minor'], pulumi.decodeInt),
      patch: pulumi.decodeOptionalInput(map['patch'], pulumi.decodeInt),
    );
  }
}
