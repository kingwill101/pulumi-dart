// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'investigation_metadata_response.dart';

/// The issue properties
class const IssuePropertiesResponse({
  /// The issue impact time (in UTC)
  required final pulumi.Input<String> impactTime,

  /// The list of investigations in the issue
  required final pulumi.Input<List<InvestigationMetadataResponse>>
  investigations,

  /// The number of investigations in the issue
  required final pulumi.Input<int> investigationsCount,

  /// The provisioning state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// The issue severity
  required final pulumi.Input<String> severity,

  /// The issue status
  required final pulumi.Input<String> status,

  /// The issue title
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'impactTime': impactTime,
      'investigations':
          pulumi.Input.mapInputValue<
            List<InvestigationMetadataResponse>,
            List<Map<String, dynamic>>
          >(
            investigations,
            (value) =>
                pulumi.Input.encodeList<
                  InvestigationMetadataResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'investigationsCount': investigationsCount,
      'provisioningState': provisioningState,
      'severity': severity,
      'status': status,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      impactTime: pulumi.decodeInput(map['impactTime'], pulumi.decodeString),
      investigations: pulumi.decodeInput(
        map['investigations'],
        (value) => pulumi.decodeObjectList(
          value,
          InvestigationMetadataResponse.fromMap,
        ),
      ),
      investigationsCount: pulumi.decodeInput(
        map['investigationsCount'],
        pulumi.decodeInt,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
