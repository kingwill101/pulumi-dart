// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Associated rulestack details
class const RulestackDetailsResponse({
  /// Rulestack location
  final pulumi.Input<String?>? location,

  /// Resource Id
  final pulumi.Input<String?>? resourceId,

  /// Associated rulestack Id
  final pulumi.Input<String?>? rulestackId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceId': ?resourceId,
      'rulestackId': ?rulestackId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      rulestackId: pulumi.decodeOptionalInput(
        map['rulestackId'],
        pulumi.decodeString,
      ),
    );
  }
}
