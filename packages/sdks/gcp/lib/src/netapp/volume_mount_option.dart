// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeMountOption({
  /// (Output)
  /// Export path of the volume.
  final pulumi.Input<String?>? export,

  /// (Output)
  /// Full export path of the volume.
  /// Format for NFS volumes: `&lt;export_ip&gt;:/&lt;shareName&gt;`
  /// Format for SMB volumes: `\\\\netbios_prefix-four_random_hex_letters.domain_name\\shareName`
  final pulumi.Input<String?>? exportFull,

  /// (Output)
  /// Human-readable mount instructions.
  final pulumi.Input<String?>? instructions,

  /// (Output)
  /// IP Address.
  final pulumi.Input<String?>? ipAddress,

  /// (Output)
  /// Protocol to mount with.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'export': ?export,
      'exportFull': ?exportFull,
      'instructions': ?instructions,
      'ipAddress': ?ipAddress,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      export: pulumi.decodeOptionalInput(map['export'], pulumi.decodeString),
      exportFull: pulumi.decodeOptionalInput(
        map['exportFull'],
        pulumi.decodeString,
      ),
      instructions: pulumi.decodeOptionalInput(
        map['instructions'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
