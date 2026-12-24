// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogAnalyticsConfigurationResponse({
  final pulumi.Input<String?>? customerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customerId': ?customerId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerId: pulumi.decodeOptionalInput(
        map['customerId'],
        pulumi.decodeString,
      ),
    );
  }
}
