// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the SR-IOV networking operator config.
class const BareMetalSrIovConfigResponse({
  /// Whether to install the SR-IOV operator.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool));
  }
}
