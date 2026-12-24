// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceNetworkConfigAuthorizedExternalNetwork({
  /// CIDR range for one authorized network of the instance.
  required final pulumi.Input<String> cidrRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cidrRange': cidrRange};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrRange: pulumi.decodeInput(map['cidrRange'], pulumi.decodeString),
    );
  }
}
