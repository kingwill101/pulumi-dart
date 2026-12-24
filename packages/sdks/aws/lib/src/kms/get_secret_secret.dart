// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecretSecret({
  final pulumi.Input<Map<String, String>?>? context,
  final pulumi.Input<List<String>?>? grantTokens,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> payload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'grantTokens': ?grantTokens,
      'name': name,
      'payload': payload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(
        map['context'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      grantTokens: pulumi.decodeOptionalInput(
        map['grantTokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      payload: pulumi.decodeInput(map['payload'], pulumi.decodeString),
    );
  }
}
