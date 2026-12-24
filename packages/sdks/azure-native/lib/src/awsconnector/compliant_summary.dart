// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'severity_summary.dart';

/// Definition of CompliantSummary
class const CompliantSummary({
  /// &lt;p&gt;The total number of resources that are compliant.&lt;/p&gt;
  final pulumi.Input<int?>? compliantCount,

  /// &lt;p&gt;A summary of the compliance severity by compliance type.&lt;/p&gt;
  final pulumi.Input<SeveritySummary?>? severitySummary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compliantCount': ?compliantCount,
      'severitySummary':
          ?pulumi.Input.mapOptionalInputValue<
            SeveritySummary,
            Map<String, dynamic>
          >(severitySummary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compliantCount: pulumi.decodeOptionalInput(
        map['compliantCount'],
        pulumi.decodeInt,
      ),
      severitySummary: pulumi.decodeOptionalObjectInput(
        map['severitySummary'],
        SeveritySummary.fromMap,
      ),
    );
  }
}
