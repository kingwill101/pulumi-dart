// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGoldengateDeploymentEnvironmentsGoldengateDeploymentEnvironment({
  /// Whether auto scaling is enabled by default for the Goldengate Deployment Environment resource.
  required final pulumi.Input<bool> autoScalingEnabled,

  /// The category of the Goldengate Deployment Environment resource.
  required final pulumi.Input<String> category,

  /// The default CPU core count of the Goldengate Deployment Environment resource.
  required final pulumi.Input<int> defaultCpuCoreCount,

  /// The display name of the Goldengate Deployment Environment resource.
  required final pulumi.Input<String> displayName,

  /// The environment type of the Goldengate Deployment Environment resource.
  required final pulumi.Input<String> environmentType,

  /// The max CPU core count of the Goldengate Deployment Environment resource.
  required final pulumi.Input<int> maxCpuCoreCount,

  /// The memory per CPU core in GBs of the Goldengate Deployment Environment resource.
  required final pulumi.Input<int> memoryGbPerCpuCore,

  /// The min CPU core count of the Goldengate Deployment Environment resource.
  required final pulumi.Input<int> minCpuCoreCount,

  /// The name of the Goldengate Deployment Environment resource.
  required final pulumi.Input<String> name,

  /// The network bandwidth per CPU core in Gbps of the Goldengate Deployment Environment resource.
  required final pulumi.Input<int> networkBandwidthGbpsPerCpuCore,

  /// The storage usage limit per CPU core in GBs of the Goldengate Deployment Environment resource.
  required final pulumi.Input<int> storageUsageLimitGbPerCpuCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingEnabled': autoScalingEnabled,
      'category': category,
      'defaultCpuCoreCount': defaultCpuCoreCount,
      'displayName': displayName,
      'environmentType': environmentType,
      'maxCpuCoreCount': maxCpuCoreCount,
      'memoryGbPerCpuCore': memoryGbPerCpuCore,
      'minCpuCoreCount': minCpuCoreCount,
      'name': name,
      'networkBandwidthGbpsPerCpuCore': networkBandwidthGbpsPerCpuCore,
      'storageUsageLimitGbPerCpuCore': storageUsageLimitGbPerCpuCore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingEnabled: pulumi.decodeInput(
        map['autoScalingEnabled'],
        pulumi.decodeBool,
      ),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      defaultCpuCoreCount: pulumi.decodeInput(
        map['defaultCpuCoreCount'],
        pulumi.decodeInt,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      maxCpuCoreCount: pulumi.decodeInput(
        map['maxCpuCoreCount'],
        pulumi.decodeInt,
      ),
      memoryGbPerCpuCore: pulumi.decodeInput(
        map['memoryGbPerCpuCore'],
        pulumi.decodeInt,
      ),
      minCpuCoreCount: pulumi.decodeInput(
        map['minCpuCoreCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkBandwidthGbpsPerCpuCore: pulumi.decodeInput(
        map['networkBandwidthGbpsPerCpuCore'],
        pulumi.decodeInt,
      ),
      storageUsageLimitGbPerCpuCore: pulumi.decodeInput(
        map['storageUsageLimitGbPerCpuCore'],
        pulumi.decodeInt,
      ),
    );
  }
}
