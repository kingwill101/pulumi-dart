// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLifecyclePolicyDocumentRuleAction({
  /// The storage class you want the lifecycle policy to transition the image to. `archive` is the only supported value.
  final pulumi.Input<String?>? targetStorageClass,

  /// Specify an action type. The supported values are `expire` (to delete images) and `transition` (to move images to archive storage).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetStorageClass': ?targetStorageClass,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetStorageClass: pulumi.decodeOptionalInput(
        map['targetStorageClass'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
