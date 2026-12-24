// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_permission_timeouts.dart';

/// Input properties used for looking up and filtering NetworkInterfacePermission resources.
class const NetworkInterfacePermissionState({
  /// Amazon Web Services account ID.
  final pulumi.Input<String?>? awsAccountId,

  /// ID of the network interface.
  final pulumi.Input<String?>? networkInterfaceId,

  /// ENI permission ID.
  final pulumi.Input<String?>? networkInterfacePermissionId,

  /// Type of permission to grant. Valid values are `INSTANCE-ATTACH` or `EIP-ASSOCIATE`.
  final pulumi.Input<String?>? permission,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<NetworkInterfacePermissionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'networkInterfaceId': ?networkInterfaceId,
      'networkInterfacePermissionId': ?networkInterfacePermissionId,
      'permission': ?permission,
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
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      networkInterfacePermissionId: pulumi.decodeOptionalInput(
        map['networkInterfacePermissionId'],
        pulumi.decodeString,
      ),
      permission: pulumi.decodeOptionalInput(
        map['permission'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        NetworkInterfacePermissionTimeouts.fromMap,
      ),
    );
  }
}
