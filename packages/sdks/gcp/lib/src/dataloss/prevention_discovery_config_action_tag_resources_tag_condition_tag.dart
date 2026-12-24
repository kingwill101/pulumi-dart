// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigActionTagResourcesTagConditionTag({
  /// The namespaced name for the tag value to attach to resources. Must be in the format `{parent_id}/{tag_key_short_name}/{short_name}`, for example, "123456/environment/prod".
  final pulumi.Input<String?>? namespacedValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespacedValue': ?namespacedValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespacedValue: pulumi.decodeOptionalInput(
        map['namespacedValue'],
        pulumi.decodeString,
      ),
    );
  }
}
