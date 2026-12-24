// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_frontdoor_rule_set_get_frontdoor_rule_set_args_doc}
/// Arguments for getFrontdoorRuleSet.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_frontdoor_rule_set_get_frontdoor_rule_set_args_doc}
class const GetFrontdoorRuleSetArgs({
  /// Specifies the name of the Front Door Rule Set to retrieve.
  required final pulumi.Input<String> name,

  /// Specifies the name of the Front Door Profile where this Front Door Rule Set exists.
  required final pulumi.Input<String> profileName,

  /// Specifies the name of the Resource Group where the Front Door Profile exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
