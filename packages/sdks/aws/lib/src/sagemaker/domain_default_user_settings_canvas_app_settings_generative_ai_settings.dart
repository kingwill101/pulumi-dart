// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultUserSettingsCanvasAppSettingsGenerativeAiSettings({
  final pulumi.Input<String?>? amazonBedrockRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'amazonBedrockRoleArn': ?amazonBedrockRoleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonBedrockRoleArn: pulumi.decodeOptionalInput(
        map['amazonBedrockRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
