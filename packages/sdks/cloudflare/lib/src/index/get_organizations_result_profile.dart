// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationsResultProfile({
  required final pulumi.Input<String> businessAddress,
  required final pulumi.Input<String> businessEmail,
  required final pulumi.Input<String> businessName,
  required final pulumi.Input<String> businessPhone,
  required final pulumi.Input<String> externalMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessAddress': businessAddress,
      'businessEmail': businessEmail,
      'businessName': businessName,
      'businessPhone': businessPhone,
      'externalMetadata': externalMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessAddress: pulumi.decodeInput(
        map['businessAddress'],
        pulumi.decodeString,
      ),
      businessEmail: pulumi.decodeInput(
        map['businessEmail'],
        pulumi.decodeString,
      ),
      businessName: pulumi.decodeInput(
        map['businessName'],
        pulumi.decodeString,
      ),
      businessPhone: pulumi.decodeInput(
        map['businessPhone'],
        pulumi.decodeString,
      ),
      externalMetadata: pulumi.decodeInput(
        map['externalMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
