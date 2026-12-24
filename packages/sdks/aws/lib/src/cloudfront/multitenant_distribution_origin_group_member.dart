// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionOriginGroupMember({
  required final pulumi.Input<String> originId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'originId': originId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originId: pulumi.decodeInput(map['originId'], pulumi.decodeString),
    );
  }
}
