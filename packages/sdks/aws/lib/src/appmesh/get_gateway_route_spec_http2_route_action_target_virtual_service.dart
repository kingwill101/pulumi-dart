// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGatewayRouteSpecHttp2RouteActionTargetVirtualService({
  required final pulumi.Input<String> virtualServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'virtualServiceName': virtualServiceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualServiceName: pulumi.decodeInput(
        map['virtualServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
