// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedPrefixListEntry({
  required final pulumi.Input<String> cidr,
  required final pulumi.Input<String> description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cidr': cidr, 'description': description};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
    );
  }
}
