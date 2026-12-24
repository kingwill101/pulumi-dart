// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information regarding the low disk mode state
class const CloudTieringLowDiskModeResponse({
  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,

  /// Low disk mode state
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
