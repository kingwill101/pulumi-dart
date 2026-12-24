// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityDeviceGroupAllowRule({
  /// Specifies which IP is not allowed to be connected to in current device group for inbound connection.
  final pulumi.Input<List<String>?>? connectionFromIpsNotAlloweds,

  /// Specifies which IP is not allowed to be connected to in current device group for outbound connection.
  final pulumi.Input<List<String>?>? connectionToIpsNotAlloweds,

  /// Specifies which local user is not allowed to login in current device group.
  final pulumi.Input<List<String>?>? localUsersNotAlloweds,

  /// Specifies which process is not allowed to be executed in current device group.
  final pulumi.Input<List<String>?>? processesNotAlloweds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionFromIpsNotAlloweds': ?connectionFromIpsNotAlloweds,
      'connectionToIpsNotAlloweds': ?connectionToIpsNotAlloweds,
      'localUsersNotAlloweds': ?localUsersNotAlloweds,
      'processesNotAlloweds': ?processesNotAlloweds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionFromIpsNotAlloweds: pulumi.decodeOptionalInput(
        map['connectionFromIpsNotAlloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionToIpsNotAlloweds: pulumi.decodeOptionalInput(
        map['connectionToIpsNotAlloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      localUsersNotAlloweds: pulumi.decodeOptionalInput(
        map['localUsersNotAlloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      processesNotAlloweds: pulumi.decodeOptionalInput(
        map['processesNotAlloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
