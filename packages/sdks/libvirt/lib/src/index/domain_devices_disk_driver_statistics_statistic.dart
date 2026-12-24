// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskDriverStatisticsStatistic({
  required final pulumi.Input<double> interval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interval': interval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeNumber),
    );
  }
}
