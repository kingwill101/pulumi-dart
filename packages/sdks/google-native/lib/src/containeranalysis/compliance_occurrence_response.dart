// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'non_compliant_file_response.dart';

/// An indication that the compliance checks in the associated ComplianceNote were not satisfied for particular resources or a specified reason.
class const ComplianceOccurrenceResponse({
  required final pulumi.Input<String> nonComplianceReason,
  required final pulumi.Input<List<NonCompliantFileResponse>> nonCompliantFiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonComplianceReason': nonComplianceReason,
      'nonCompliantFiles':
          pulumi.Input.mapInputValue<
            List<NonCompliantFileResponse>,
            List<Map<String, dynamic>>
          >(
            nonCompliantFiles,
            (value) =>
                pulumi.Input.encodeList<
                  NonCompliantFileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonComplianceReason: pulumi.decodeInput(
        map['nonComplianceReason'],
        pulumi.decodeString,
      ),
      nonCompliantFiles: pulumi.decodeInput(
        map['nonCompliantFiles'],
        (value) =>
            pulumi.decodeObjectList(value, NonCompliantFileResponse.fromMap),
      ),
    );
  }
}
