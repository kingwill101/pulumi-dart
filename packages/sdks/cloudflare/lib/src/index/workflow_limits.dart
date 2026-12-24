// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowLimits({final pulumi.Input<int?>? steps}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'steps': ?steps};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      steps: pulumi.decodeOptionalInput(map['steps'], pulumi.decodeInt),
    );
  }
}
