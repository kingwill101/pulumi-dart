// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_list_local_rulestack_app_ids_args_doc}
/// Arguments for listLocalRulestackAppIds.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_list_local_rulestack_app_ids_args_doc}
class const ListLocalRulestackAppIdsArgs({
  final pulumi.Input<String?>? appIdVersion,
  final pulumi.Input<String?>? appPrefix,

  /// LocalRulestack resource name
  required final pulumi.Input<String> localRulestackName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<String?>? skip,
  final pulumi.Input<int?>? top,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appIdVersion': ?appIdVersion,
      'appPrefix': ?appPrefix,
      'localRulestackName': localRulestackName,
      'resourceGroupName': resourceGroupName,
      'skip': ?skip,
      'top': ?top,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appIdVersion: pulumi.decodeOptionalInput(
        map['appIdVersion'],
        pulumi.decodeString,
      ),
      appPrefix: pulumi.decodeOptionalInput(
        map['appPrefix'],
        pulumi.decodeString,
      ),
      localRulestackName: pulumi.decodeInput(
        map['localRulestackName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeString),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
    );
  }
}
