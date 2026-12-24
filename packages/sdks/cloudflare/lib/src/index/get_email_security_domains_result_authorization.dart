// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityDomainsResultAuthorization({
  required final pulumi.Input<bool> authorized,
  required final pulumi.Input<String> statusMessage,
  required final pulumi.Input<String> timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorized': authorized,
      'statusMessage': statusMessage,
      'timestamp': timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorized: pulumi.decodeInput(map['authorized'], pulumi.decodeBool),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
    );
  }
}
