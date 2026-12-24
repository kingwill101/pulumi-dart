// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionFunctionConnectionFunctionConfigKeyValueStoreAssociation({
  /// ARN of the key value store.
  required final pulumi.Input<String> keyValueStoreArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyValueStoreArn': keyValueStoreArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyValueStoreArn: pulumi.decodeInput(
        map['keyValueStoreArn'],
        pulumi.decodeString,
      ),
    );
  }
}
