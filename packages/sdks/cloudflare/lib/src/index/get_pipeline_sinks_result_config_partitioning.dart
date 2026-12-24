// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPipelineSinksResultConfigPartitioning({
  /// The pattern of the date string
  required final pulumi.Input<String> timePattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'timePattern': timePattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timePattern: pulumi.decodeInput(map['timePattern'], pulumi.decodeString),
    );
  }
}
