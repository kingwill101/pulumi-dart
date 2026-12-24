// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ExclusionByResourceTypes
class const ExclusionByResourceTypesResponse({
  /// &lt;p&gt;A comma-separated list of resource types to exclude from recording by the configuration recorder.&lt;/p&gt;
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
