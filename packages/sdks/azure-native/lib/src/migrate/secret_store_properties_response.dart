// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecretStorePropertiesResponse({
  required final pulumi.Input<String> inputType,
  final pulumi.Input<String?>? secretStoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputType': inputType,
      'secretStoreId': ?secretStoreId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputType: pulumi.decodeInput(map['inputType'], pulumi.decodeString),
      secretStoreId: pulumi.decodeOptionalInput(
        map['secretStoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
