// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerUlimit({
  /// Hard limit for the ulimit type.
  required final pulumi.Input<int> hardLimit,

  /// Name of the job definition to register. It can be up to 128 letters long. It can contain uppercase and lowercase letters, numbers, hyphens (-), and underscores (_).
  required final pulumi.Input<String> name,

  /// Soft limit for the ulimit type.
  required final pulumi.Input<int> softLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hardLimit': hardLimit,
      'name': name,
      'softLimit': softLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hardLimit: pulumi.decodeInput(map['hardLimit'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      softLimit: pulumi.decodeInput(map['softLimit'], pulumi.decodeInt),
    );
  }
}
