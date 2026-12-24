// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApplicationTemplate.
class const GetApplicationTemplateResult({
  /// List of categories for this templated application.
  final List<String>? categories,

  /// The display name for the templated application.
  final String? displayName,

  /// Home page URL of the templated application.
  final String? homepageUrl,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// URL to retrieve the logo for this templated application.
  final String? logoUrl,

  /// Name of the publisher for this templated application.
  final String? publisher,

  /// List of provisioning modes supported by this templated application.
  final List<String>? supportedProvisioningTypes,

  /// List of single sign on modes supported by this templated application.
  final List<String>? supportedSingleSignOnModes,

  /// The ID of the templated application.
  final String? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories': ?categories,
      'displayName': ?displayName,
      'homepageUrl': ?homepageUrl,
      'id': ?id,
      'logoUrl': ?logoUrl,
      'publisher': ?publisher,
      'supportedProvisioningTypes': ?supportedProvisioningTypes,
      'supportedSingleSignOnModes': ?supportedSingleSignOnModes,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptional(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      homepageUrl: pulumi.decodeOptional(
        map['homepageUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logoUrl: pulumi.decodeOptional(map['logoUrl'], pulumi.decodeString),
      publisher: pulumi.decodeOptional(map['publisher'], pulumi.decodeString),
      supportedProvisioningTypes: pulumi.decodeOptional(
        map['supportedProvisioningTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedSingleSignOnModes: pulumi.decodeOptional(
        map['supportedSingleSignOnModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      templateId: pulumi.decodeOptional(map['templateId'], pulumi.decodeString),
    );
  }
}
