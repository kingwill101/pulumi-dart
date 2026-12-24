// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the Membership resource.
class const MembershipStateResponseGkehubV1beta1({
  /// The current state of the Membership resource.
  required final pulumi.Input<String> code,

  /// This field is never set by the Hub Service.
  required final pulumi.Input<String> description,

  /// This field is never set by the Hub Service.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'description': description,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
