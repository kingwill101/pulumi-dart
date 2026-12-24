// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BillingGroupMetadata({
  required final pulumi.Input<String> creationDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'creationDate': creationDate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationDate: pulumi.decodeInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
    );
  }
}
