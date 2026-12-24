// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerPoolsResultOriginHeader({
  /// The 'Host' header allows to override the hostname set in the HTTP request. Current support is 1 'Host' header override per origin.
  required final pulumi.Input<List<String>> hosts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hosts': hosts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
