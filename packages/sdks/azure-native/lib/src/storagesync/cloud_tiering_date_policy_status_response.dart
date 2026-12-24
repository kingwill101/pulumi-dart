// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the date policy
class const CloudTieringDatePolicyStatusResponse({
  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,

  /// Most recent access time of tiered files
  required final pulumi.Input<String> tieredFilesMostRecentAccessTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
      'tieredFilesMostRecentAccessTimestamp':
          tieredFilesMostRecentAccessTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      tieredFilesMostRecentAccessTimestamp: pulumi.decodeInput(
        map['tieredFilesMostRecentAccessTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
