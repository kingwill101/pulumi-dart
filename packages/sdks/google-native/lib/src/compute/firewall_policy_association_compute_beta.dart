// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyAssociationComputeBeta({
  /// The target that the firewall policy is attached to.
  final pulumi.Input<String?>? attachmentTarget,

  /// The name for an association.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentTarget': ?attachmentTarget,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentTarget: pulumi.decodeOptionalInput(
        map['attachmentTarget'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
