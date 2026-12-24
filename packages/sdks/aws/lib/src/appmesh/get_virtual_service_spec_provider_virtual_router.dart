// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualServiceSpecProviderVirtualRouter({
  required final pulumi.Input<String> virtualRouterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'virtualRouterName': virtualRouterName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualRouterName: pulumi.decodeInput(
        map['virtualRouterName'],
        pulumi.decodeString,
      ),
    );
  }
}
