// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderBatching({
  final pulumi.Input<bool?>? enableBatching,
  final pulumi.Input<String?>? sendAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableBatching': ?enableBatching,
      'sendAfter': ?sendAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableBatching: pulumi.decodeOptionalInput(
        map['enableBatching'],
        pulumi.decodeBool,
      ),
      sendAfter: pulumi.decodeOptionalInput(
        map['sendAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
