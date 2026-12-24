// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Common properties for Layer2 Configuration.
class Layer2ConfigurationResponse {
  /// List of network device interfaces resource IDs.
  final pulumi.Input<List<String>?>? interfaces;

  /// MTU of the packets between PE & CE.
  final pulumi.Input<int?>? mtu;

  /// Creates a new [Layer2ConfigurationResponse].
  /// [interfaces] List of network device interfaces resource IDs.
  /// [mtu] MTU of the packets between PE & CE.
  new({this.interfaces, pulumi.Input<int?>? mtu})
    : mtu = mtu ?? pulumi.Input.fromValue(1500);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interfaces': ?interfaces, 'mtu': ?mtu};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interfaces: pulumi.decodeOptionalInput(
        map['interfaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mtu: pulumi.decodeOptionalInput(map['mtu'], pulumi.decodeInt),
    );
  }
}
