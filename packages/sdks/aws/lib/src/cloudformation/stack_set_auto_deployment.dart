// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StackSetAutoDeployment({
  /// A list of StackSet ARNs that this StackSet depends on for auto-deployment operations. When auto-deployment is triggered, operations will be sequenced to ensure all dependencies complete successfully before this StackSet's operation begins.
  final pulumi.Input<List<String>?>? dependsOnStackSets,

  /// Whether or not auto-deployment is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Whether or not to retain stacks when the account is removed.
  final pulumi.Input<bool?>? retainStacksOnAccountRemoval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOnStackSets': ?dependsOnStackSets,
      'enabled': ?enabled,
      'retainStacksOnAccountRemoval': ?retainStacksOnAccountRemoval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOnStackSets: pulumi.decodeOptionalInput(
        map['dependsOnStackSets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      retainStacksOnAccountRemoval: pulumi.decodeOptionalInput(
        map['retainStacksOnAccountRemoval'],
        pulumi.decodeBool,
      ),
    );
  }
}
