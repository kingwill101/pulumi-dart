// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrganizationProfile.
class const GetOrganizationProfileResult({
  final String? businessAddress,
  final String? businessEmail,
  final String? businessName,
  final String? businessPhone,
  final String? externalMetadata,
  final String? organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessAddress': ?businessAddress,
      'businessEmail': ?businessEmail,
      'businessName': ?businessName,
      'businessPhone': ?businessPhone,
      'externalMetadata': ?externalMetadata,
      'organizationId': ?organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessAddress: pulumi.decodeOptional(
        map['businessAddress'],
        pulumi.decodeString,
      ),
      businessEmail: pulumi.decodeOptional(
        map['businessEmail'],
        pulumi.decodeString,
      ),
      businessName: pulumi.decodeOptional(
        map['businessName'],
        pulumi.decodeString,
      ),
      businessPhone: pulumi.decodeOptional(
        map['businessPhone'],
        pulumi.decodeString,
      ),
      externalMetadata: pulumi.decodeOptional(
        map['externalMetadata'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeOptional(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
