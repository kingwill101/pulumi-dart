// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualServiceSpecProviderVirtualRouter({
  /// Name of the virtual router that is acting as a service provider. Must be between 1 and 255 characters in length.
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
