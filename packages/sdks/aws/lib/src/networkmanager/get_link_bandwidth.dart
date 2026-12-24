// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLinkBandwidth({
  /// Download speed in Mbps.
  required final pulumi.Input<int> downloadSpeed,

  /// Upload speed in Mbps.
  required final pulumi.Input<int> uploadSpeed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'downloadSpeed': downloadSpeed,
      'uploadSpeed': uploadSpeed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      downloadSpeed: pulumi.decodeInput(map['downloadSpeed'], pulumi.decodeInt),
      uploadSpeed: pulumi.decodeInput(map['uploadSpeed'], pulumi.decodeInt),
    );
  }
}
