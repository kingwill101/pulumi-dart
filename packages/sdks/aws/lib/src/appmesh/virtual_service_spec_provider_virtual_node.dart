// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualServiceSpecProviderVirtualNode({
  /// Name of the virtual node that is acting as a service provider. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> virtualNodeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'virtualNodeName': virtualNodeName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualNodeName: pulumi.decodeInput(
        map['virtualNodeName'],
        pulumi.decodeString,
      ),
    );
  }
}
