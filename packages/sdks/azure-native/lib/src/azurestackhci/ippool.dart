// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes IPPool
class const IPPool({
  /// End of the IP address pool
  final pulumi.Input<String?>? end,

  /// Type of the IP Pool [vm, vippool]
  final pulumi.Input<dynamic>? ipPoolType,

  /// Name of the IP-Pool
  final pulumi.Input<String?>? name,

  /// Start of the IP address pool
  final pulumi.Input<String?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'end': ?end,
      'ipPoolType': ?ipPoolType,
      'name': ?name,
      'start': ?start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      ipPoolType: pulumi.decodeOptionalInput(
        map['ipPoolType'],
        (value) => value,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
    );
  }
}
