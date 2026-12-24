// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseUserSettingAcl({
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> permission,
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'permission': permission,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
