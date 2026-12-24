// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcOriginVpcOriginEndpointConfigOriginSslProtocols({
  required final pulumi.Input<List<String>> items,
  required final pulumi.Input<int> quantity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'items': items, 'quantity': quantity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      quantity: pulumi.decodeInput(map['quantity'], pulumi.decodeInt),
    );
  }
}
