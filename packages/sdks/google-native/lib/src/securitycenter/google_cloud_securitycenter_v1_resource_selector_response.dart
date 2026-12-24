// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource for selecting resource type.
class const GoogleCloudSecuritycenterV1ResourceSelectorResponse({
  /// The resource types to run the detector on.
  required final pulumi.Input<List<String>> resourceTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceTypes': resourceTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceTypes: pulumi.decodeInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
