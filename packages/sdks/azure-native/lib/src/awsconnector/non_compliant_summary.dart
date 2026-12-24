// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'severity_summary.dart';

/// Definition of NonCompliantSummary
class const NonCompliantSummary({
  /// &lt;p&gt;The total number of compliance items that aren't compliant.&lt;/p&gt;
  final pulumi.Input<int?>? nonCompliantCount,

  /// &lt;p&gt;A summary of the non-compliance severity by compliance type&lt;/p&gt;
  final pulumi.Input<SeveritySummary?>? severitySummary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonCompliantCount': ?nonCompliantCount,
      'severitySummary':
          ?pulumi.Input.mapOptionalInputValue<
            SeveritySummary,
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
        SeveritySummary.fromMap,
      ),
    );
  }
}
