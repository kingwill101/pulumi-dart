// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudVmClustersCloudVmClusterIdentityConnector({
  /// The connection state of the identity connector.
  /// Possible values:
  /// CONNECTION_STATE_UNSPECIFIED
  /// CONNECTED
  /// PARTIALLY_CONNECTED
  /// DISCONNECTED
  /// UNKNOWN
  required final pulumi.Input<String> connectionState,

  /// A google managed service account on which customers can grant roles to access resources in the customer project.
  required final pulumi.Input<String> serviceAgentEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionState': connectionState,
      'serviceAgentEmail': serviceAgentEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionState: pulumi.decodeInput(
        map['connectionState'],
        pulumi.decodeString,
      ),
      serviceAgentEmail: pulumi.decodeInput(
        map['serviceAgentEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
