// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetContactChannelDeliveryAddress({
  required final pulumi.Input<String> simpleAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'simpleAddress': simpleAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      simpleAddress: pulumi.decodeInput(
        map['simpleAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
