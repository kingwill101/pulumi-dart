// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Outbound traffic options over virtual network.
class const OutboundVnetRoutingResponse({
  /// Enables all other routing options defined in OutboundVnetRouting if this setting is set to true.
  final pulumi.Input<bool?>? allTraffic,

  /// This causes all outbound traffic to have Virtual Network Security Groups and User Defined Routes applied. Previously called VnetRouteAllEnabled.
  final pulumi.Input<bool?>? applicationTraffic,

  /// Enables Backup and Restore operations over virtual network. Previously called VnetBackupRestoreEnabled
  final pulumi.Input<bool?>? backupRestoreTraffic,

  /// Enables accessing content over virtual network. Previously called VnetContentShareEnabled
  final pulumi.Input<bool?>? contentShareTraffic,

  /// Enables pulling image over Virtual Network. Previously called VnetImagePullEnabled.
  final pulumi.Input<bool?>? imagePullTraffic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allTraffic': ?allTraffic,
      'applicationTraffic': ?applicationTraffic,
      'backupRestoreTraffic': ?backupRestoreTraffic,
      'contentShareTraffic': ?contentShareTraffic,
      'imagePullTraffic': ?imagePullTraffic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allTraffic: pulumi.decodeOptionalInput(
        map['allTraffic'],
        pulumi.decodeBool,
      ),
      applicationTraffic: pulumi.decodeOptionalInput(
        map['applicationTraffic'],
        pulumi.decodeBool,
      ),
      backupRestoreTraffic: pulumi.decodeOptionalInput(
        map['backupRestoreTraffic'],
        pulumi.decodeBool,
      ),
      contentShareTraffic: pulumi.decodeOptionalInput(
        map['contentShareTraffic'],
        pulumi.decodeBool,
      ),
      imagePullTraffic: pulumi.decodeOptionalInput(
        map['imagePullTraffic'],
        pulumi.decodeBool,
      ),
    );
  }
}
