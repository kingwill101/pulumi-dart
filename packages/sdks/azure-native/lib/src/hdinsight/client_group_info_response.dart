// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The information of AAD security group.
class const ClientGroupInfoResponse({
  /// The AAD security group id.
  final pulumi.Input<String?>? groupId,

  /// The AAD security group name.
  final pulumi.Input<String?>? groupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': ?groupId, 'groupName': ?groupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
    );
  }
}
