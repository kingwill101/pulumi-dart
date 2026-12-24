// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableServerSideEncryption({
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'kmsKeyArn': kmsKeyArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      kmsKeyArn: pulumi.decodeInput(map['kmsKeyArn'], pulumi.decodeString),
    );
  }
}
