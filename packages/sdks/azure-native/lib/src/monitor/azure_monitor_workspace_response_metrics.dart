// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties related to the metrics container in the Azure Monitor Workspace
class const AzureMonitorWorkspaceResponseMetrics({
  /// An internal identifier for the metrics container. Only to be used by the system
  required final pulumi.Input<String> internalId,

  /// The Prometheus query endpoint for the Azure Monitor Workspace
  required final pulumi.Input<String> prometheusQueryEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internalId': internalId,
      'prometheusQueryEndpoint': prometheusQueryEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internalId: pulumi.decodeInput(map['internalId'], pulumi.decodeString),
      prometheusQueryEndpoint: pulumi.decodeInput(
        map['prometheusQueryEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
