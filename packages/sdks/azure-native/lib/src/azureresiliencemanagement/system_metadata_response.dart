// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Internal System Metadata, to be used by internal components only.
class const SystemMetadataResponse({
  /// Indicates if the Initial system configuration of the Drill is complete or not.
  required final pulumi.Input<String> initialConfig,

  /// An indication whether a intrested resource type is present in drill resource.
  required final pulumi.Input<List<String>> resourceTypeCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialConfig': initialConfig,
      'resourceTypeCategories': resourceTypeCategories,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialConfig: pulumi.decodeInput(
        map['initialConfig'],
        pulumi.decodeString,
      ),
      resourceTypeCategories: pulumi.decodeInput(
        map['resourceTypeCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
