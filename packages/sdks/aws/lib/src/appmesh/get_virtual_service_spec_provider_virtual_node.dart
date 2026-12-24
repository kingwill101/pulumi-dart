// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualServiceSpecProviderVirtualNode({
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
