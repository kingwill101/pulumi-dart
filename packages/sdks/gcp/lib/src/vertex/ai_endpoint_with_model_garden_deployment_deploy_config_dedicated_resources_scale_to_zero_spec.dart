// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiEndpointWithModelGardenDeploymentDeployConfigDedicatedResourcesScaleToZeroSpec({
  /// (Optional, Beta)
  /// Duration of no traffic before scaling to zero. [MinValue=300] (5
  /// minutes) [MaxValue=28800] (8 hours)
  final pulumi.Input<String?>? idleScaledownPeriod,

  /// (Optional, Beta)
  /// Minimum duration that a deployment will be scaled up before traffic is
  /// evaluated for potential scale-down. [MinValue=300] (5 minutes)
  /// [MaxValue=28800] (8 hours)
  final pulumi.Input<String?>? minScaleupPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleScaledownPeriod': ?idleScaledownPeriod,
      'minScaleupPeriod': ?minScaleupPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleScaledownPeriod: pulumi.decodeOptionalInput(
        map['idleScaledownPeriod'],
        pulumi.decodeString,
      ),
      minScaleupPeriod: pulumi.decodeOptionalInput(
        map['minScaleupPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
