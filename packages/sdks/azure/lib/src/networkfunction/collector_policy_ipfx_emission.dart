// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CollectorPolicyIpfxEmission({
  /// A list of emission destination types. The only possible value is `AzureMonitor`. Changing this forces a new Network Function Collector Policy to be created.
  ///
  /// &gt; **Note:** Please use the `azure.monitoring.DiagnosticSetting` resource to forward logs to a Log Analytics Workspace.
  required final pulumi.Input<String> destinationTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destinationTypes': destinationTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationTypes: pulumi.decodeInput(
        map['destinationTypes'],
        pulumi.decodeString,
      ),
    );
  }
}
