// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancersLoadBalancerServiceHealthCheckHttp({
  required final pulumi.Input<String> domain,
  required final pulumi.Input<String> path,
  required final pulumi.Input<String> response,
  required final pulumi.Input<List<int>> statusCodes,
  required final pulumi.Input<bool> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'path': path,
      'response': response,
      'statusCodes': statusCodes,
      'tls': tls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      response: pulumi.decodeInput(map['response'], pulumi.decodeString),
      statusCodes: pulumi.decodeInput(
        map['statusCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      tls: pulumi.decodeInput(map['tls'], pulumi.decodeBool),
    );
  }
}
