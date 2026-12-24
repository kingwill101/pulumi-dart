// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Data({
  required final pulumi.Input<String> private,
  required final pulumi.Input<String> public,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'private': private,
      'public': public,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      private: pulumi.decodeInput(map['private'], pulumi.decodeString),
      public: pulumi.decodeInput(map['public'], pulumi.decodeString),
    );
  }
}
