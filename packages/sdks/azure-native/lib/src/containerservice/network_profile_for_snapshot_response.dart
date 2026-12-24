// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// network profile for managed cluster snapshot, these properties are read only.
class const NetworkProfileForSnapshotResponse({
  /// loadBalancerSku for managed cluster snapshot.
  final pulumi.Input<String?>? loadBalancerSku,

  /// networkMode for managed cluster snapshot.
  final pulumi.Input<String?>? networkMode,

  /// networkPlugin for managed cluster snapshot.
  final pulumi.Input<String?>? networkPlugin,

  /// NetworkPluginMode for managed cluster snapshot.
  final pulumi.Input<String?>? networkPluginMode,

  /// networkPolicy for managed cluster snapshot.
  final pulumi.Input<String?>? networkPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerSku': ?loadBalancerSku,
      'networkMode': ?networkMode,
      'networkPlugin': ?networkPlugin,
      'networkPluginMode': ?networkPluginMode,
      'networkPolicy': ?networkPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerSku: pulumi.decodeOptionalInput(
        map['loadBalancerSku'],
        pulumi.decodeString,
      ),
      networkMode: pulumi.decodeOptionalInput(
        map['networkMode'],
        pulumi.decodeString,
      ),
      networkPlugin: pulumi.decodeOptionalInput(
        map['networkPlugin'],
        pulumi.decodeString,
      ),
      networkPluginMode: pulumi.decodeOptionalInput(
        map['networkPluginMode'],
        pulumi.decodeString,
      ),
      networkPolicy: pulumi.decodeOptionalInput(
        map['networkPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
