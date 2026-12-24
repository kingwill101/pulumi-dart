// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The filters that will be applied to determine which resources to remediate.
class const RemediationFiltersResponse({
  /// The resource locations that will be remediated.
  final pulumi.Input<List<String>?>? locations,

  /// The IDs of the resources that will be remediated. Can specify at most 100 IDs. This filter cannot be used when ReEvaluateCompliance is set to ReEvaluateCompliance, and cannot be empty if provided.
  final pulumi.Input<List<String>?>? resourceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'resourceIds': ?resourceIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceIds: pulumi.decodeOptionalInput(
        map['resourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
