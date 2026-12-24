// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetControlOrganizationIntelligenceFindingsSummaryFindingSummarySummaryDetail({
  /// The count of impacted resources.
  required final pulumi.Input<String> count,

  /// A short description about the FindingSummary.
  required final pulumi.Input<String> description,

  /// The percentage of impacted resources.
  required final pulumi.Input<double> percentage,

  /// The type of Cloud resource this summary detail applies to.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'description': description,
      'percentage': percentage,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeNumber),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
