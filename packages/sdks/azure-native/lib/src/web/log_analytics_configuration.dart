// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogAnalyticsConfiguration({
  final pulumi.Input<String?>? customerId,
  final pulumi.Input<String?>? sharedKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerId': ?customerId,
      'sharedKey': ?sharedKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerId: pulumi.decodeOptionalInput(
        map['customerId'],
        pulumi.decodeString,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
    );
  }
}
