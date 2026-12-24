// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_endpoint.dart';

/// {@template pulumi_cdn_afdtarget_group_args_doc}
/// The set of arguments for AFDTargetGroup.
/// {@endtemplate}
/// {@macro pulumi_cdn_afdtarget_group_args_doc}
class const AFDTargetGroupArgs({
  /// Name of the Azure Front Door Standard or Azure Front Door Premium which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// Name of the Resource group within the Azure subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// TargetEndpoint list referenced by this target group.
  required final pulumi.Input<List<TargetEndpoint>> targetEndpoints,

  /// Name of the Target Group under the profile.
  final pulumi.Input<String?>? targetGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'targetEndpoints':
          pulumi.Input.mapInputValue<
            List<TargetEndpoint>,
            List<Map<String, dynamic>>
          >(
            targetEndpoints,
            (value) =>
                pulumi.Input.encodeList<TargetEndpoint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'targetGroupName': ?targetGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetEndpoints: pulumi.decodeInput(
        map['targetEndpoints'],
        (value) => pulumi.decodeObjectList(value, TargetEndpoint.fromMap),
      ),
      targetGroupName: pulumi.decodeOptionalInput(
        map['targetGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
