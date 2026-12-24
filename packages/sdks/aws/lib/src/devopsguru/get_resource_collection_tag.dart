// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResourceCollectionTag({
  /// An AWS tag key that is used to identify the AWS resources that DevOps Guru analyzes.
  required final pulumi.Input<String> appBoundaryKey,

  /// Array of tag values.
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
