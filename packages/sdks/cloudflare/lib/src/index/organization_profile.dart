// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationProfile({
  final pulumi.Input<String?>? businessAddress,
  final pulumi.Input<String?>? businessEmail,
  final pulumi.Input<String?>? businessName,
  final pulumi.Input<String?>? businessPhone,
  final pulumi.Input<String?>? externalMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessAddress': ?businessAddress,
      'businessEmail': ?businessEmail,
      'businessName': ?businessName,
      'businessPhone': ?businessPhone,
      'externalMetadata': ?externalMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessAddress: pulumi.decodeOptionalInput(
        map['businessAddress'],
        pulumi.decodeString,
      ),
      businessEmail: pulumi.decodeOptionalInput(
        map['businessEmail'],
        pulumi.decodeString,
      ),
      businessName: pulumi.decodeOptionalInput(
        map['businessName'],
        pulumi.decodeString,
      ),
      businessPhone: pulumi.decodeOptionalInput(
        map['businessPhone'],
        pulumi.decodeString,
      ),
      externalMetadata: pulumi.decodeOptionalInput(
        map['externalMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
