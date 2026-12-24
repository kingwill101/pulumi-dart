// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceCollectionTags({
  /// An AWS tag key that is used to identify the AWS resources that DevOps Guru analyzes. All AWS resources in your account and Region tagged with this key make up your DevOps Guru application and analysis boundary. The key must begin with the prefix `DevOps-Guru-`. Any casing can be used for the prefix, but the associated tags __must use the same casing__ in their tag key.
  required final pulumi.Input<String> appBoundaryKey,

  /// Array of tag values. These can be used to further filter for specific resources within the application boundary. To analyze all resources tagged with the `appBoundaryKey` regardless of the corresponding tag value, this array should be a single item containing a wildcard (`"*"`).
  required final pulumi.Input<List<String>> tagValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appBoundaryKey': appBoundaryKey,
      'tagValues': tagValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appBoundaryKey: pulumi.decodeInput(
        map['appBoundaryKey'],
        pulumi.decodeString,
      ),
      tagValues: pulumi.decodeInput(
        map['tagValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
