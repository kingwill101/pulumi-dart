// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resources_resource_tag_mapping_list_compliance_detail.dart';

class const GetResourcesResourceTagMappingList({
  /// List of objects with information that shows whether a resource is compliant with the effective tag policy, including details on any noncompliant tag keys.
  required final pulumi.Input<
    List<GetResourcesResourceTagMappingListComplianceDetail>
  >
  complianceDetails,

  /// ARN of the resource.
  required final pulumi.Input<String> resourceArn,

  /// Map of tags assigned to the resource.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceDetails':
          pulumi.Input.mapInputValue<
            List<GetResourcesResourceTagMappingListComplianceDetail>,
            List<Map<String, dynamic>>
          >(
            complianceDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcesResourceTagMappingListComplianceDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceArn': resourceArn,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceDetails: pulumi.decodeInput(
        map['complianceDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcesResourceTagMappingListComplianceDetail.fromMap,
        ),
      ),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
