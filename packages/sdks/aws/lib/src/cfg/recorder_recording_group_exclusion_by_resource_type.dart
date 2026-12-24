// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecorderRecordingGroupExclusionByResourceType({
  /// A list that specifies the types of AWS resources for which AWS Config excludes records configuration changes. See [relevant part of AWS Docs](http://docs.aws.amazon.com/config/latest/APIReference/API_ResourceIdentifier.html#config-Type-ResourceIdentifier-resourceType) for available types.
  final pulumi.Input<List<String>?>? resourceTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceTypes': ?resourceTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
