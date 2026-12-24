// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Common configurations for an Engine.
class const GoogleCloudDiscoveryengineV1alphaEngineCommonConfig({
  /// The name of the company, business or entity that is associated with the engine. Setting this may help improve LLM related features.
  final pulumi.Input<String?>? companyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'companyName': ?companyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      companyName: pulumi.decodeOptionalInput(
        map['companyName'],
        pulumi.decodeString,
      ),
    );
  }
}
