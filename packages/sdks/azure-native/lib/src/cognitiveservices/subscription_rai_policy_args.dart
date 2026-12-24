// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_policy_properties.dart';

/// {@template pulumi_cognitiveservices_subscription_rai_policy_args_doc}
/// The set of arguments for SubscriptionRaiPolicy.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_subscription_rai_policy_args_doc}
class const SubscriptionRaiPolicyArgs({
  /// Properties of Cognitive Services RaiPolicy.
  final pulumi.Input<RaiPolicyProperties?>? properties,

  /// The name of the RaiPolicy associated with the Cognitive Services Account
  final pulumi.Input<String?>? raiPolicyName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RaiPolicyProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'raiPolicyName': ?raiPolicyName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RaiPolicyProperties.fromMap,
      ),
      raiPolicyName: pulumi.decodeOptionalInput(
        map['raiPolicyName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
