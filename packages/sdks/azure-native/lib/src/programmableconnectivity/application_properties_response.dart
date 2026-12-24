// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details about the Application that would use the Operator's Network APIs.
class const ApplicationPropertiesResponse({
  /// Description of the application.
  final pulumi.Input<String?>? applicationDescription,

  /// The category that describes the application.
  final pulumi.Input<String?>? applicationType,

  /// Legal name of the organization owning the application.
  final pulumi.Input<String?>? legalName,

  /// Name of the application.
  final pulumi.Input<String?>? name,

  /// A description of the organization owning the application.
  final pulumi.Input<String?>? organizationDescription,

  /// Email address of the Privacy contact or Data Protection officer of the organization.
  final pulumi.Input<String?>? privacyContactEmailAddress,

  /// Unique Tax Number for the user's organization in the country/region the APC Gateway is being purchased.
  final pulumi.Input<String?>? taxNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationDescription': ?applicationDescription,
      'applicationType': ?applicationType,
      'legalName': ?legalName,
      'name': ?name,
      'organizationDescription': ?organizationDescription,
      'privacyContactEmailAddress': ?privacyContactEmailAddress,
      'taxNumber': ?taxNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationDescription: pulumi.decodeOptionalInput(
        map['applicationDescription'],
        pulumi.decodeString,
      ),
      applicationType: pulumi.decodeOptionalInput(
        map['applicationType'],
        pulumi.decodeString,
      ),
      legalName: pulumi.decodeOptionalInput(
        map['legalName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationDescription: pulumi.decodeOptionalInput(
        map['organizationDescription'],
        pulumi.decodeString,
      ),
      privacyContactEmailAddress: pulumi.decodeOptionalInput(
        map['privacyContactEmailAddress'],
        pulumi.decodeString,
      ),
      taxNumber: pulumi.decodeOptionalInput(
        map['taxNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
