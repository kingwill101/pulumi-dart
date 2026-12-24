// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Onprem disk details data.
class const DiskDetailsResponse({
  /// The hard disk max size in MB.
  final pulumi.Input<double?>? maxSizeMB,

  /// The VHD Id.
  final pulumi.Input<String?>? vhdId,

  /// The VHD name.
  final pulumi.Input<String?>? vhdName,

  /// The type of the volume.
  final pulumi.Input<String?>? vhdType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxSizeMB': ?maxSizeMB,
      'vhdId': ?vhdId,
      'vhdName': ?vhdName,
      'vhdType': ?vhdType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxSizeMB: pulumi.decodeOptionalInput(
        map['maxSizeMB'],
        pulumi.decodeNumber,
      ),
      vhdId: pulumi.decodeOptionalInput(map['vhdId'], pulumi.decodeString),
      vhdName: pulumi.decodeOptionalInput(map['vhdName'], pulumi.decodeString),
      vhdType: pulumi.decodeOptionalInput(map['vhdType'], pulumi.decodeString),
    );
  }
}
