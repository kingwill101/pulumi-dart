// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExadbVmClusterIdentityConnector({
  /// (Output)
  /// The connection state of the identity connector.
  /// Possible values:
  /// CONNECTION_STATE_UNSPECIFIED
  /// CONNECTED
  /// PARTIALLY_CONNECTED
  /// DISCONNECTED
  /// UNKNOWN
  final pulumi.Input<String?>? connectionState,

  /// (Output)
  /// A google managed service account on which customers can grant roles to access resources in the customer project.
  final pulumi.Input<String?>? serviceAgentEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionState': ?connectionState,
      'serviceAgentEmail': ?serviceAgentEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionState: pulumi.decodeOptionalInput(
        map['connectionState'],
        pulumi.decodeString,
      ),
      serviceAgentEmail: pulumi.decodeOptionalInput(
        map['serviceAgentEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
