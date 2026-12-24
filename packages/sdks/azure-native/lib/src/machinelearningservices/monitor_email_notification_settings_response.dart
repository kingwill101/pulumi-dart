// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitorEmailNotificationSettingsResponse({
  /// The email recipient list which has a limitation of 499 characters in total.
  final pulumi.Input<List<String>?>? emails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'emails': ?emails};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emails: pulumi.decodeOptionalInput(
        map['emails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
