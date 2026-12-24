// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterMaintenancePolicyRecurringMaintenanceWindowDelayUntil({
  required final pulumi.Input<int> day,
  required final pulumi.Input<int> month,
  required final pulumi.Input<int> year,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': day, 'month': month, 'year': year};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeInt),
      month: pulumi.decodeInput(map['month'], pulumi.decodeInt),
      year: pulumi.decodeInput(map['year'], pulumi.decodeInt),
    );
  }
}
