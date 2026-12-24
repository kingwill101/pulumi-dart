// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of OriginGroupMember
class const OriginGroupMemberResponse({
  /// The ID for an origin in an origin group.
  final pulumi.Input<String?>? originId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'originId': ?originId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originId: pulumi.decodeOptionalInput(
        map['originId'],
        pulumi.decodeString,
      ),
    );
  }
}
