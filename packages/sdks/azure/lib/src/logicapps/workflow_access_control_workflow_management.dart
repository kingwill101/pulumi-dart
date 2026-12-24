// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowAccessControlWorkflowManagement({
  /// A list of the allowed caller IP address ranges.
  required final pulumi.Input<List<String>> allowedCallerIpAddressRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCallerIpAddressRanges': allowedCallerIpAddressRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCallerIpAddressRanges: pulumi.decodeInput(
        map['allowedCallerIpAddressRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
