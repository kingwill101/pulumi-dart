// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VMwareClusterDataplaneV2({
  /// Enable advanced networking which requires dataplaneV2Enabled to be set true.
  final pulumi.Input<bool?>? advancedNetworking,

  /// Enables Dataplane V2.
  final pulumi.Input<bool?>? dataplaneV2Enabled,

  /// Enable Dataplane V2 for clusters with Windows nodes.
  final pulumi.Input<bool?>? windowsDataplaneV2Enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedNetworking': ?advancedNetworking,
      'dataplaneV2Enabled': ?dataplaneV2Enabled,
      'windowsDataplaneV2Enabled': ?windowsDataplaneV2Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedNetworking: pulumi.decodeOptionalInput(
        map['advancedNetworking'],
        pulumi.decodeBool,
      ),
      dataplaneV2Enabled: pulumi.decodeOptionalInput(
        map['dataplaneV2Enabled'],
        pulumi.decodeBool,
      ),
      windowsDataplaneV2Enabled: pulumi.decodeOptionalInput(
        map['windowsDataplaneV2Enabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
