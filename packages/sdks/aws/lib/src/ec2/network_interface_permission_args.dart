// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_permission_timeouts.dart';

/// {@template pulumi_ec2_network_interface_permission_network_interface_permission_args_doc}
/// The set of arguments for NetworkInterfacePermission.
/// {@endtemplate}
/// {@macro pulumi_ec2_network_interface_permission_network_interface_permission_args_doc}
class const NetworkInterfacePermissionArgs({
  /// Amazon Web Services account ID.
  required final pulumi.Input<String> awsAccountId,

  /// ID of the network interface.
  required final pulumi.Input<String> networkInterfaceId,

  /// Type of permission to grant. Valid values are `INSTANCE-ATTACH` or `EIP-ASSOCIATE`.
  required final pulumi.Input<String> permission,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<NetworkInterfacePermissionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': awsAccountId,
      'networkInterfaceId': networkInterfaceId,
      'permission': permission,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfacePermissionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        NetworkInterfacePermissionTimeouts.fromMap,
      ),
    );
  }
}
