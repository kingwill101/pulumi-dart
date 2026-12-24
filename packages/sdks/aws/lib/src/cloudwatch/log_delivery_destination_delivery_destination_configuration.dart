// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogDeliveryDestinationDeliveryDestinationConfiguration({
  /// The ARN of the AWS destination that this delivery destination represents. Required when `deliveryDestinationConfiguration` is specified.
  final pulumi.Input<String?>? destinationResourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destinationResourceArn': ?destinationResourceArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationResourceArn: pulumi.decodeOptionalInput(
        map['destinationResourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
