// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInsightsAccessScopeExcludePathThroughResourceResourceStatement({
  /// List of resource types.
  /// Cannot be specified together with `resources`.
  final pulumi.Input<List<String>?>? resourceTypes,

  /// List of resource ARNs.
  /// Cannot be specified together with `resourceTypes`.
  final pulumi.Input<List<String>?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceTypes': ?resourceTypes,
      'resources': ?resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
