// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventConnectionAuthParametersApiKey({
  /// Header Name.
  required final pulumi.Input<String> key,

  /// Header Value. Created and stored in AWS Secrets Manager.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
