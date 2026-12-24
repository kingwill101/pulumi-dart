// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters that can be configured on Windows nodes. Windows Node Config that define the parameters that will be used to configure the Windows node pool settings
class const WindowsNodeConfigResponseContainerV1beta1({
  /// OSVersion specifies the Windows node config to be used on the node
  required final pulumi.Input<String> osVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'osVersion': osVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osVersion: pulumi.decodeInput(map['osVersion'], pulumi.decodeString),
    );
  }
}
