// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoutersRouterBgpAdvertisedIpRange({
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> range,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'range': range};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      range: pulumi.decodeInput(map['range'], pulumi.decodeString),
    );
  }
}
