// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by secretInvoke.
class const SecretInvokeResult({
  final String? response,
  final bool? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'response': ?response,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      response: pulumi.decodeOptional(map['response'], pulumi.decodeString),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeBool),
    );
  }
}
