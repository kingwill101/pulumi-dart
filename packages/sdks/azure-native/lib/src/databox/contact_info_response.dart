// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contact Info.
class const ContactInfoResponse({
  /// Contact name of the person.
  required final pulumi.Input<String> contactName,

  /// Mobile number of the contact person.
  final pulumi.Input<String?>? mobile,

  /// Phone number of the contact person.
  required final pulumi.Input<String> phone,

  /// Phone extension number of the contact person.
  final pulumi.Input<String?>? phoneExtension,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactName': contactName,
      'mobile': ?mobile,
      'phone': phone,
      'phoneExtension': ?phoneExtension,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactName: pulumi.decodeInput(map['contactName'], pulumi.decodeString),
      mobile: pulumi.decodeOptionalInput(map['mobile'], pulumi.decodeString),
      phone: pulumi.decodeInput(map['phone'], pulumi.decodeString),
      phoneExtension: pulumi.decodeOptionalInput(
        map['phoneExtension'],
        pulumi.decodeString,
      ),
    );
  }
}
