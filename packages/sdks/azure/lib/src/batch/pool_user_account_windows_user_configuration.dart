// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolUserAccountWindowsUserConfiguration({
  /// Specifies login mode for the user. The default value for VirtualMachineConfiguration pools is interactive mode and for CloudServiceConfiguration pools is batch mode. Values supported are "Batch" and "Interactive".
  required final pulumi.Input<String> loginMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'loginMode': loginMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loginMode: pulumi.decodeInput(map['loginMode'], pulumi.decodeString),
    );
  }
}
