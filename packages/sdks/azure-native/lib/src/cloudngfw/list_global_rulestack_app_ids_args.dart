// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_list_global_rulestack_app_ids_args_doc}
/// Arguments for listGlobalRulestackAppIds.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_list_global_rulestack_app_ids_args_doc}
class const ListGlobalRulestackAppIdsArgs({
  final pulumi.Input<String?>? appIdVersion,
  final pulumi.Input<String?>? appPrefix,

  /// GlobalRulestack resource name
  required final pulumi.Input<String> globalRulestackName,
  final pulumi.Input<String?>? skip,
  final pulumi.Input<int?>? top,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appIdVersion': ?appIdVersion,
      'appPrefix': ?appPrefix,
      'globalRulestackName': globalRulestackName,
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
      globalRulestackName: pulumi.decodeInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeString),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
    );
  }
}
