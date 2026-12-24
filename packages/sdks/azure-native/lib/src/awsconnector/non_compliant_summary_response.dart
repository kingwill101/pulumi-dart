// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'severity_summary_response.dart';

/// Definition of NonCompliantSummary
class const NonCompliantSummaryResponse({
  /// &lt;p&gt;The total number of compliance items that aren't compliant.&lt;/p&gt;
  final pulumi.Input<int?>? nonCompliantCount,

  /// &lt;p&gt;A summary of the non-compliance severity by compliance type&lt;/p&gt;
  final pulumi.Input<SeveritySummaryResponse?>? severitySummary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonCompliantCount': ?nonCompliantCount,
      'severitySummary':
          ?pulumi.Input.mapOptionalInputValue<
            SeveritySummaryResponse,
            Map<String, dynamic>
          >(severitySummary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonCompliantCount: pulumi.decodeOptionalInput(
        map['nonCompliantCount'],
        pulumi.decodeInt,
      ),
      severitySummary: pulumi.decodeOptionalObjectInput(
        map['severitySummary'],
        SeveritySummaryResponse.fromMap,
      ),
    );
  }
}
