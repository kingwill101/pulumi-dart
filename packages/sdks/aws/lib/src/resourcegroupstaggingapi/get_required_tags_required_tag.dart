// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRequiredTagsRequiredTag({
  /// CloudFormation resource types assigned the required tag keys.
  required final pulumi.Input<List<String>> cloudFormationResourceTypes,

  /// Tag keys marked as required in the `reportRequiredTagFor` block of the effective tag policy.
  required final pulumi.Input<List<String>> reportingTagKeys,

  /// Resource type for the required tag keys.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudFormationResourceTypes': cloudFormationResourceTypes,
      'reportingTagKeys': reportingTagKeys,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudFormationResourceTypes: pulumi.decodeInput(
        map['cloudFormationResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reportingTagKeys: pulumi.decodeInput(
        map['reportingTagKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
