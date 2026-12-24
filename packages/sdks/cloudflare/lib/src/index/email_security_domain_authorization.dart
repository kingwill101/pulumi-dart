// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EmailSecurityDomainAuthorization({
  final pulumi.Input<bool?>? authorized,
  final pulumi.Input<String?>? statusMessage,
  final pulumi.Input<String?>? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorized': ?authorized,
      'statusMessage': ?statusMessage,
      'timestamp': ?timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorized: pulumi.decodeOptionalInput(
        map['authorized'],
        pulumi.decodeBool,
      ),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
