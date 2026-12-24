// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeliveryChannelSnapshotDeliveryProperties({
  /// The frequency with which AWS Config recurringly delivers configuration snapshotsE.g., `One_Hour` or `Three_Hours`. Valid values are listed [here](https://docs.aws.amazon.com/config/latest/APIReference/API_ConfigSnapshotDeliveryProperties.html#API_ConfigSnapshotDeliveryProperties_Contents).
  final pulumi.Input<String?>? deliveryFrequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deliveryFrequency': ?deliveryFrequency};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryFrequency: pulumi.decodeOptionalInput(
        map['deliveryFrequency'],
        pulumi.decodeString,
      ),
    );
  }
}
