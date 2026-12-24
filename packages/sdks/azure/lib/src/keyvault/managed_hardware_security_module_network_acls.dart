// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedHardwareSecurityModuleNetworkAcls({
  /// Specifies which traffic can bypass the network rules. Possible values are `AzureServices` and `None`.
  required final pulumi.Input<String> bypass,

  /// The Default Action to use. Possible values are `Allow` and `Deny`.
  required final pulumi.Input<String> defaultAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bypass': bypass, 'defaultAction': defaultAction};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypass: pulumi.decodeInput(map['bypass'], pulumi.decodeString),
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
    );
  }
}
