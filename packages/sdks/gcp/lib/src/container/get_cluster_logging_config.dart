// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterLoggingConfig({
  /// GKE components exposing logs. Valid values include SYSTEM_COMPONENTS, APISERVER, CONTROLLER_MANAGER, KCP_CONNECTION, KCP_SSHD, KCP_HPA, KCP_VPA, SCHEDULER, and WORKLOADS.
  required final pulumi.Input<List<String>> enableComponents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableComponents': enableComponents};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableComponents: pulumi.decodeInput(
        map['enableComponents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
