// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of SeveritySummary
class const SeveritySummaryResponse({
  /// &lt;p&gt;The total number of resources or compliance items that have a severity level of &lt;code&gt;Critical&lt;/code&gt;. Critical severity is determined by the organization that published the compliance items.&lt;/p&gt;
  final pulumi.Input<int?>? criticalCount,

  /// &lt;p&gt;The total number of resources or compliance items that have a severity level of high. High severity is determined by the organization that published the compliance items.&lt;/p&gt;
  final pulumi.Input<int?>? highCount,

  /// &lt;p&gt;The total number of resources or compliance items that have a severity level of informational. Informational severity is determined by the organization that published the compliance items.&lt;/p&gt;
  final pulumi.Input<int?>? informationalCount,

  /// &lt;p&gt;The total number of resources or compliance items that have a severity level of low. Low severity is determined by the organization that published the compliance items.&lt;/p&gt;
  final pulumi.Input<int?>? lowCount,

  /// &lt;p&gt;The total number of resources or compliance items that have a severity level of medium. Medium severity is determined by the organization that published the compliance items.&lt;/p&gt;
  final pulumi.Input<int?>? mediumCount,

  /// &lt;p&gt;The total number of resources or compliance items that have a severity level of unspecified. Unspecified severity is determined by the organization that published the compliance items.&lt;/p&gt;
  final pulumi.Input<int?>? unspecifiedCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criticalCount': ?criticalCount,
      'highCount': ?highCount,
      'informationalCount': ?informationalCount,
      'lowCount': ?lowCount,
      'mediumCount': ?mediumCount,
      'unspecifiedCount': ?unspecifiedCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criticalCount: pulumi.decodeOptionalInput(
        map['criticalCount'],
        pulumi.decodeInt,
      ),
      highCount: pulumi.decodeOptionalInput(map['highCount'], pulumi.decodeInt),
      informationalCount: pulumi.decodeOptionalInput(
        map['informationalCount'],
        pulumi.decodeInt,
      ),
      lowCount: pulumi.decodeOptionalInput(map['lowCount'], pulumi.decodeInt),
      mediumCount: pulumi.decodeOptionalInput(
        map['mediumCount'],
        pulumi.decodeInt,
      ),
      unspecifiedCount: pulumi.decodeOptionalInput(
        map['unspecifiedCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
