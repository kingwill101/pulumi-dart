// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyPolicyDetailActionIncludeResources({
  /// Specifies whether the lifecycle action should apply to distributed AMIs.
  final pulumi.Input<bool?>? amis,

  /// Specifies whether the lifecycle action should apply to distributed containers.
  final pulumi.Input<bool?>? containers,

  /// Specifies whether the lifecycle action should apply to snapshots associated with distributed AMIs.
  final pulumi.Input<bool?>? snapshots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amis': ?amis,
      'containers': ?containers,
      'snapshots': ?snapshots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amis: pulumi.decodeOptionalInput(map['amis'], pulumi.decodeBool),
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        pulumi.decodeBool,
      ),
      snapshots: pulumi.decodeOptionalInput(
        map['snapshots'],
        pulumi.decodeBool,
      ),
    );
  }
}
