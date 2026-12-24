// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains all the contact details of the customer.
class const ContactDetailsResponse({
  /// The name of the company.
  required final pulumi.Input<String> companyName,

  /// The contact person name.
  required final pulumi.Input<String> contactPerson,

  /// The email list.
  required final pulumi.Input<List<String>> emailList,

  /// The phone number.
  required final pulumi.Input<String> phone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'companyName': companyName,
      'contactPerson': contactPerson,
      'emailList': emailList,
      'phone': phone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      companyName: pulumi.decodeInput(map['companyName'], pulumi.decodeString),
      contactPerson: pulumi.decodeInput(
        map['contactPerson'],
        pulumi.decodeString,
      ),
      emailList: pulumi.decodeInput(
        map['emailList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      phone: pulumi.decodeInput(map['phone'], pulumi.decodeString),
    );
  }
}
