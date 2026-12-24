// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyPolicyDetailsEventSourceParameters({
  /// The snapshot description that can trigger the policy. The description pattern is specified using a regular expression. The policy runs only if a snapshot with a description that matches the specified pattern is shared with your account.
  required final pulumi.Input<String> descriptionRegex,

  /// The type of event. Currently, only `shareSnapshot` events are supported.
  required final pulumi.Input<String> eventType,

  /// The IDs of the AWS accounts that can trigger policy by sharing snapshots with your account. The policy only runs if one of the specified AWS accounts shares a snapshot with your account.
  required final pulumi.Input<List<String>> snapshotOwners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'descriptionRegex': descriptionRegex,
      'eventType': eventType,
      'snapshotOwners': snapshotOwners,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      descriptionRegex: pulumi.decodeInput(
        map['descriptionRegex'],
        pulumi.decodeString,
      ),
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      snapshotOwners: pulumi.decodeInput(
        map['snapshotOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
