// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_policy_properties.dart';

/// {@template pulumi_cognitiveservices_rai_policy_args_doc}
/// The set of arguments for RaiPolicy.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_rai_policy_args_doc}
class const RaiPolicyArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Properties of Cognitive Services RaiPolicy.
  final pulumi.Input<RaiPolicyProperties?>? properties,

  /// The name of the RaiPolicy associated with the Cognitive Services Account
  final pulumi.Input<String?>? raiPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RaiPolicyProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'raiPolicyName': ?raiPolicyName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RaiPolicyProperties.fromMap,
      ),
      raiPolicyName: pulumi.decodeOptionalInput(
        map['raiPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
