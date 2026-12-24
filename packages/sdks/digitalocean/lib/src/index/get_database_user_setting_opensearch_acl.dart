// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseUserSettingOpensearchAcl({
  required final pulumi.Input<String> index,
  required final pulumi.Input<String> permission,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'index': index, 'permission': permission};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      index: pulumi.decodeInput(map['index'], pulumi.decodeString),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
    );
  }
}
