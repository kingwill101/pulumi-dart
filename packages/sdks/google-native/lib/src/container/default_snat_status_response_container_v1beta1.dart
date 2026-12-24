// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DefaultSnatStatus contains the desired state of whether default sNAT should be disabled on the cluster.
class const DefaultSnatStatusResponseContainerV1beta1({
  /// Disables cluster default sNAT rules.
  required final pulumi.Input<bool> disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disabled': disabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
