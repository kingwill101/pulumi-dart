// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Routing rule.
class const ResourceTypeRegistrationPropertiesRoutingRuleResponse({
  /// Hosted resource type.
  final pulumi.Input<String?>? hostResourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostResourceType': ?hostResourceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostResourceType: pulumi.decodeOptionalInput(
        map['hostResourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
