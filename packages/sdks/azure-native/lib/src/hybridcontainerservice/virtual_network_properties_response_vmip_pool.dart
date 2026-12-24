// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkPropertiesResponseVmipPool({
  /// Ending IP address for the IP Pool
  final pulumi.Input<String?>? endIP,

  /// Starting IP address for the IP Pool
  final pulumi.Input<String?>? startIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endIP': ?endIP, 'startIP': ?startIP};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIP: pulumi.decodeOptionalInput(map['endIP'], pulumi.decodeString),
      startIP: pulumi.decodeOptionalInput(map['startIP'], pulumi.decodeString),
    );
  }
}
