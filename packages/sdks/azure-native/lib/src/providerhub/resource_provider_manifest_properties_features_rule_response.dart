// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The features rule.
class const ResourceProviderManifestPropertiesFeaturesRuleResponse({
  /// The required feature policy.
  required final pulumi.Input<String> requiredFeaturesPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'requiredFeaturesPolicy': requiredFeaturesPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requiredFeaturesPolicy: pulumi.decodeInput(
        map['requiredFeaturesPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
