// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ippool_info_response.dart';

/// Describes IPPool
class const IPPoolResponse({
  /// End of the IP address pool
  final pulumi.Input<String?>? end,

  /// IPPool info
  final pulumi.Input<IPPoolInfoResponse?>? info,

  /// Type of the IP Pool [vm, vippool]
  final pulumi.Input<String?>? ipPoolType,

  /// Name of the IP-Pool
  final pulumi.Input<String?>? name,

  /// Start of the IP address pool
  final pulumi.Input<String?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'end': ?end,
      'info':
          ?pulumi.Input.mapOptionalInputValue<
            IPPoolInfoResponse,
            Map<String, dynamic>
          >(info, (value) => value.toMap()),
      'ipPoolType': ?ipPoolType,
      'name': ?name,
      'start': ?start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      info: pulumi.decodeOptionalObjectInput(
        map['info'],
        IPPoolInfoResponse.fromMap,
      ),
      ipPoolType: pulumi.decodeOptionalInput(
        map['ipPoolType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
    );
  }
}
