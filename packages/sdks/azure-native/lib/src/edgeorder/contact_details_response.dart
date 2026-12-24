// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contact Details.
class const ContactDetailsResponse({
  /// Contact name of the person.
  final pulumi.Input<String?>? contactName,

  /// List of Email-ids to be notified about job progress.
  final pulumi.Input<List<String>?>? emailList,

  /// Mobile number of the contact person.
  final pulumi.Input<String?>? mobile,

  /// Phone number of the contact person.
  final pulumi.Input<String?>? phone,

  /// Phone extension number of the contact person.
  final pulumi.Input<String?>? phoneExtension,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactName': ?contactName,
      'emailList': ?emailList,
      'mobile': ?mobile,
      'phone': ?phone,
      'phoneExtension': ?phoneExtension,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactName: pulumi.decodeOptionalInput(
        map['contactName'],
        pulumi.decodeString,
      ),
      emailList: pulumi.decodeOptionalInput(
        map['emailList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mobile: pulumi.decodeOptionalInput(map['mobile'], pulumi.decodeString),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      phoneExtension: pulumi.decodeOptionalInput(
        map['phoneExtension'],
        pulumi.decodeString,
      ),
    );
  }
}
