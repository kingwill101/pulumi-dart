// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesApplicationInsights({
  final pulumi.Input<bool?>? disableGeneratedRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disableGeneratedRule': ?disableGeneratedRule};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableGeneratedRule: pulumi.decodeOptionalInput(
        map['disableGeneratedRule'],
        pulumi.decodeBool,
      ),
    );
  }
}
