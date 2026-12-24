// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstancePscInstanceConfigPscAutoConnection({
  /// The consumer network for the PSC service automation, example:
  /// "projects/vpc-host-project/global/networks/default".
  /// The consumer network might be hosted a different project than the
  /// consumer project. The API expects the consumer project specified to be
  /// the project ID (and not the project number)
  required final pulumi.Input<String> consumerNetwork,

  /// The status of the service connection policy.
  required final pulumi.Input<String> consumerNetworkStatus,

  /// The consumer project to which the PSC service automation endpoint will
  /// be created. The API expects the consumer project to be the project ID(
  /// and not the project number).
  required final pulumi.Input<String> consumerProject,

  /// The IP address of the PSC service automation endpoint.
  required final pulumi.Input<String> ipAddress,

  /// The status of the PSC service automation connection.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerNetwork': consumerNetwork,
      'consumerNetworkStatus': consumerNetworkStatus,
      'consumerProject': consumerProject,
      'ipAddress': ipAddress,
      'status': status,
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
      consumerProject: pulumi.decodeInput(
        map['consumerProject'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
