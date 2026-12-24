// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_organization_profile_organization_profile_args_doc}
/// The set of arguments for OrganizationProfile.
/// {@endtemplate}
/// {@macro pulumi_index_organization_profile_organization_profile_args_doc}
class const OrganizationProfileArgs({
  final pulumi.Input<String?>? businessAddress,
  final pulumi.Input<String?>? businessEmail,
  final pulumi.Input<String?>? businessName,
  final pulumi.Input<String?>? businessPhone,
  final pulumi.Input<String?>? externalMetadata,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessAddress': ?businessAddress,
      'businessEmail': ?businessEmail,
      'businessName': ?businessName,
      'businessPhone': ?businessPhone,
      'externalMetadata': ?externalMetadata,
      'organizationId': organizationId,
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
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
