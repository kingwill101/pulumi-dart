// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkBandwidth({
  /// Download speed in Mbps.
  final pulumi.Input<int?>? downloadSpeed,

  /// Upload speed in Mbps.
  final pulumi.Input<int?>? uploadSpeed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'downloadSpeed': ?downloadSpeed,
      'uploadSpeed': ?uploadSpeed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      downloadSpeed: pulumi.decodeOptionalInput(
        map['downloadSpeed'],
        pulumi.decodeInt,
      ),
      uploadSpeed: pulumi.decodeOptionalInput(
        map['uploadSpeed'],
        pulumi.decodeInt,
      ),
    );
  }
}
