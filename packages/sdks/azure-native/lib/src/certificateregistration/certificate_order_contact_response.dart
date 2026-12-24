// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateOrderContactResponse({
  final pulumi.Input<String?>? email,
  final pulumi.Input<String?>? nameFirst,
  final pulumi.Input<String?>? nameLast,
  final pulumi.Input<String?>? phone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'nameFirst': ?nameFirst,
      'nameLast': ?nameLast,
      'phone': ?phone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      nameFirst: pulumi.decodeOptionalInput(
        map['nameFirst'],
        pulumi.decodeString,
      ),
      nameLast: pulumi.decodeOptionalInput(
        map['nameLast'],
        pulumi.decodeString,
      ),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
    );
  }
}
