// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EventHub configurations
class const EventHubResponse({
  /// Resource ID of EventHub
  final pulumi.Input<String?>? id,

  /// EventHub name
  final pulumi.Input<String?>? name,

  /// EventHub namespace
  final pulumi.Input<String?>? nameSpace,

  /// EventHub policy name
  final pulumi.Input<String?>? policyName,

  /// Subscription Id
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'nameSpace': ?nameSpace,
      'policyName': ?policyName,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameSpace: pulumi.decodeOptionalInput(
        map['nameSpace'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
