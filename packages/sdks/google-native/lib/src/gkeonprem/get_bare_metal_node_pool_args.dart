// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkeonprem_v1_get_bare_metal_node_pool_args_doc}
/// Arguments for getBareMetalNodePool.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_v1_get_bare_metal_node_pool_args_doc}
class const GetBareMetalNodePoolArgs({
  required final pulumi.Input<String> bareMetalClusterId,
  required final pulumi.Input<String> bareMetalNodePoolId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bareMetalClusterId': bareMetalClusterId,
      'bareMetalNodePoolId': bareMetalNodePoolId,
      'location': location,
      'project': ?project,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bareMetalClusterId: pulumi.decodeInput(
        map['bareMetalClusterId'],
        pulumi.decodeString,
      ),
      bareMetalNodePoolId: pulumi.decodeInput(
        map['bareMetalNodePoolId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
