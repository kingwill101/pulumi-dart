// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableGlobalSecondaryIndexKeySchema({
  required final pulumi.Input<String> attributeName,
  required final pulumi.Input<String> keyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': attributeName,
      'keyType': keyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
    );
  }
}
