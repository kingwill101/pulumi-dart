// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResourcesResourceTagMappingListComplianceDetail({
  /// Whether the resource is compliant.
  /// * `keysWithNoncompliantValues ` - Set of tag keys with non-compliant tag values.
  /// * `nonCompliantKeys ` - Set of non-compliant tag keys.
  required final pulumi.Input<bool> complianceStatus,
  required final pulumi.Input<List<String>> keysWithNoncompliantValues,
  required final pulumi.Input<List<String>> nonCompliantKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceStatus': complianceStatus,
      'keysWithNoncompliantValues': keysWithNoncompliantValues,
      'nonCompliantKeys': nonCompliantKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceStatus: pulumi.decodeInput(
        map['complianceStatus'],
        pulumi.decodeBool,
      ),
      keysWithNoncompliantValues: pulumi.decodeInput(
        map['keysWithNoncompliantValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nonCompliantKeys: pulumi.decodeInput(
        map['nonCompliantKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
