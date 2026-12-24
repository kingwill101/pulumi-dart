// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServicePrincipalFeature({
  /// Whether this service principal represents a custom SAML application
  final pulumi.Input<bool?>? customSingleSignOnApp,

  /// Whether this service principal represents an Enterprise Application
  final pulumi.Input<bool?>? enterpriseApplication,

  /// Whether this service principal represents a gallery application
  final pulumi.Input<bool?>? galleryApplication,

  /// Whether this app is visible to users in My Apps and Office 365 Launcher
  final pulumi.Input<bool?>? visibleToUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSingleSignOnApp': ?customSingleSignOnApp,
      'enterpriseApplication': ?enterpriseApplication,
      'galleryApplication': ?galleryApplication,
      'visibleToUsers': ?visibleToUsers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSingleSignOnApp: pulumi.decodeOptionalInput(
        map['customSingleSignOnApp'],
        pulumi.decodeBool,
      ),
      enterpriseApplication: pulumi.decodeOptionalInput(
        map['enterpriseApplication'],
        pulumi.decodeBool,
      ),
      galleryApplication: pulumi.decodeOptionalInput(
        map['galleryApplication'],
        pulumi.decodeBool,
      ),
      visibleToUsers: pulumi.decodeOptionalInput(
        map['visibleToUsers'],
        pulumi.decodeBool,
      ),
    );
  }
}
