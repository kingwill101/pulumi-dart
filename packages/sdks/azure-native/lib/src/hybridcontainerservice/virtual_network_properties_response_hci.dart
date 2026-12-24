// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Infrastructure network profile for HCI platform
class const VirtualNetworkPropertiesResponseHci({
  /// Group in MOC(Microsoft On-premises Cloud)
  final pulumi.Input<String?>? mocGroup,

  /// Location in MOC(Microsoft On-premises Cloud)
  final pulumi.Input<String?>? mocLocation,

  /// Virtual Network name in MOC(Microsoft On-premises Cloud)
  final pulumi.Input<String?>? mocVnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mocGroup': ?mocGroup,
      'mocLocation': ?mocLocation,
      'mocVnetName': ?mocVnetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mocGroup: pulumi.decodeOptionalInput(
        map['mocGroup'],
        pulumi.decodeString,
      ),
      mocLocation: pulumi.decodeOptionalInput(
        map['mocLocation'],
        pulumi.decodeString,
      ),
      mocVnetName: pulumi.decodeOptionalInput(
        map['mocVnetName'],
        pulumi.decodeString,
      ),
    );
  }
}
