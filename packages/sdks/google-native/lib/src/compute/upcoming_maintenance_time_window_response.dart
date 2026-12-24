// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a window of time using two timestamps: `earliest` and `latest`.
class const UpcomingMaintenanceTimeWindowResponse({
  required final pulumi.Input<String> earliest,
  required final pulumi.Input<String> latest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'earliest': earliest, 'latest': latest};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earliest: pulumi.decodeInput(map['earliest'], pulumi.decodeString),
      latest: pulumi.decodeInput(map['latest'], pulumi.decodeString),
    );
  }
}
