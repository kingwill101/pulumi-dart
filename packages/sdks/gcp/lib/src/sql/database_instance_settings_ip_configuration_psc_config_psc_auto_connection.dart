// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsIpConfigurationPscConfigPscAutoConnection({
  /// "The consumer network of this consumer endpoint. This must be a resource path that includes both the host project and the network name. For example, `projects/project1/global/networks/network1`. The consumer host project of this network might be different from the consumer service project."
  required final pulumi.Input<String> consumerNetwork,

  /// (Output) The connection policy status of the consumer network.
  final pulumi.Input<String?>? consumerNetworkStatus,

  /// The project ID of consumer service project of this consumer endpoint.
  final pulumi.Input<String?>? consumerServiceProjectId,

  /// (Output) The status of the automated DNS provisioning for the instance.
  final pulumi.Input<String?>? instanceAutoDnsStatus,

  /// (Output) The IP address of the consumer endpoint.
  final pulumi.Input<String?>? ipAddress,

  /// (Output) The service connection policy created for the auto connection.
  final pulumi.Input<String?>? serviceConnectionPolicy,

  /// (Output) The result of the service connection policy creation.
  final pulumi.Input<String?>? serviceConnectionPolicyCreationResult,

  /// (Output) The connection status of the consumer endpoint.
  final pulumi.Input<String?>? status,

  /// (Output) The status of the automated DNS provisioning for the write endpoint.
  final pulumi.Input<String?>? writeEndpointAutoDnsStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerNetwork': consumerNetwork,
      'consumerNetworkStatus': ?consumerNetworkStatus,
      'consumerServiceProjectId': ?consumerServiceProjectId,
      'instanceAutoDnsStatus': ?instanceAutoDnsStatus,
      'ipAddress': ?ipAddress,
      'serviceConnectionPolicy': ?serviceConnectionPolicy,
      'serviceConnectionPolicyCreationResult':
          ?serviceConnectionPolicyCreationResult,
      'status': ?status,
      'writeEndpointAutoDnsStatus': ?writeEndpointAutoDnsStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerNetwork: pulumi.decodeInput(
        map['consumerNetwork'],
        pulumi.decodeString,
      ),
      consumerNetworkStatus: pulumi.decodeOptionalInput(
        map['consumerNetworkStatus'],
        pulumi.decodeString,
      ),
      consumerServiceProjectId: pulumi.decodeOptionalInput(
        map['consumerServiceProjectId'],
        pulumi.decodeString,
      ),
      instanceAutoDnsStatus: pulumi.decodeOptionalInput(
        map['instanceAutoDnsStatus'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      serviceConnectionPolicy: pulumi.decodeOptionalInput(
        map['serviceConnectionPolicy'],
        pulumi.decodeString,
      ),
      serviceConnectionPolicyCreationResult: pulumi.decodeOptionalInput(
        map['serviceConnectionPolicyCreationResult'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      writeEndpointAutoDnsStatus: pulumi.decodeOptionalInput(
        map['writeEndpointAutoDnsStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
