// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThingGroupMetadataRootToParentGroup({
  final pulumi.Input<String?>? groupArn,
  final pulumi.Input<String?>? groupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupArn': ?groupArn, 'groupName': ?groupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupArn: pulumi.decodeOptionalInput(
        map['groupArn'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
    );
  }
}
