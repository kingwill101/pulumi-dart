// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of a blueprint assignment. This field is readonly.
class const AssignmentStatusResponse({
  /// Last modified time of this blueprint definition.
  required final pulumi.Input<String> lastModified,

  /// List of resources that were created by the blueprint assignment.
  required final pulumi.Input<List<String>> managedResources,

  /// Creation time of this blueprint definition.
  required final pulumi.Input<String> timeCreated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastModified': lastModified,
      'managedResources': managedResources,
      'timeCreated': timeCreated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastModified: pulumi.decodeInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      managedResources: pulumi.decodeInput(
        map['managedResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeCreated: pulumi.decodeInput(map['timeCreated'], pulumi.decodeString),
    );
  }
}
