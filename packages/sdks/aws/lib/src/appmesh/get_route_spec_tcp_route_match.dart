// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRouteSpecTcpRouteMatch({required final pulumi.Input<int> port}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(port: pulumi.decodeInput(map['port'], pulumi.decodeInt));
  }
}
