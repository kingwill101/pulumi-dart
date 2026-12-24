// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of GroupIdentifier
class const GroupIdentifierResponse({
  /// &lt;p&gt;The ID of the security group.&lt;/p&gt;
  final pulumi.Input<String?>? groupId,

  /// &lt;p&gt;The name of the security group.&lt;/p&gt;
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
