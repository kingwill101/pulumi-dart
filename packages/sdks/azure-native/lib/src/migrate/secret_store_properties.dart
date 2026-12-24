// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecretStoreProperties({
  final pulumi.Input<String?>? secretStoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretStoreId': ?secretStoreId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretStoreId: pulumi.decodeOptionalInput(
        map['secretStoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
