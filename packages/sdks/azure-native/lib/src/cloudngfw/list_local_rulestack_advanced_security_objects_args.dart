// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_list_local_rulestack_advanced_security_objects_args_doc}
/// Arguments for listLocalRulestackAdvancedSecurityObjects.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_list_local_rulestack_advanced_security_objects_args_doc}
class const ListLocalRulestackAdvancedSecurityObjectsArgs({
  /// LocalRulestack resource name
  required final pulumi.Input<String> localRulestackName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<String?>? skip,
  final pulumi.Input<int?>? top,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localRulestackName': localRulestackName,
      'resourceGroupName': resourceGroupName,
      'skip': ?skip,
      'top': ?top,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
