// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceSettingIpConfigurationPscConfigPscAutoConnection({
  /// The consumer network of this consumer endpoint. This must be a resource path that includes both the host project and the network name. The consumer host project of this network might be different from the consumer service project.
  required final pulumi.Input<String> consumerNetwork,

  /// The connection policy status of the consumer network.
  required final pulumi.Input<String> consumerNetworkStatus,

  /// The project ID of consumer service project of this consumer endpoint.
  required final pulumi.Input<String> consumerServiceProjectId,

  /// The status of the automated DNS provisioning for the instance.
  required final pulumi.Input<String> instanceAutoDnsStatus,

  /// The IP address of the consumer endpoint.
  required final pulumi.Input<String> ipAddress,

  /// The service connection policy created for the auto connection.
  required final pulumi.Input<String> serviceConnectionPolicy,

  /// The result of the service connection policy creation.
  required final pulumi.Input<String> serviceConnectionPolicyCreationResult,

  /// The connection status of the consumer endpoint.
  required final pulumi.Input<String> status,

  /// The status of the automated DNS provisioning for the write endpoint.
  required final pulumi.Input<String> writeEndpointAutoDnsStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerNetwork': consumerNetwork,
      'consumerNetworkStatus': consumerNetworkStatus,
      'consumerServiceProjectId': consumerServiceProjectId,
      'instanceAutoDnsStatus': instanceAutoDnsStatus,
      'ipAddress': ipAddress,
      'serviceConnectionPolicy': serviceConnectionPolicy,
      'serviceConnectionPolicyCreationResult':
          serviceConnectionPolicyCreationResult,
      'status': status,
      'writeEndpointAutoDnsStatus': writeEndpointAutoDnsStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerNetwork: pulumi.decodeInput(
        map['consumerNetwork'],
        pulumi.decodeString,
      ),
      consumerNetworkStatus: pulumi.decodeInput(
        map['consumerNetworkStatus'],
        pulumi.decodeString,
      ),
      consumerServiceProjectId: pulumi.decodeInput(
        map['consumerServiceProjectId'],
        pulumi.decodeString,
      ),
      instanceAutoDnsStatus: pulumi.decodeInput(
        map['instanceAutoDnsStatus'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      serviceConnectionPolicy: pulumi.decodeInput(
        map['serviceConnectionPolicy'],
        pulumi.decodeString,
      ),
      serviceConnectionPolicyCreationResult: pulumi.decodeInput(
        map['serviceConnectionPolicyCreationResult'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      writeEndpointAutoDnsStatus: pulumi.decodeInput(
        map['writeEndpointAutoDnsStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
