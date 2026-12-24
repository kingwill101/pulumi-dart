// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServicePrincipalFeature({
  /// Whether this service principal represents a custom SAML application.
  required final pulumi.Input<bool> customSingleSignOnApp,

  /// Whether this service principal represents an Enterprise Application.
  required final pulumi.Input<bool> enterpriseApplication,

  /// Whether this service principal represents a gallery application.
  required final pulumi.Input<bool> galleryApplication,

  /// Whether this app is visible to users in My Apps and Office 365 Launcher.
  required final pulumi.Input<bool> visibleToUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSingleSignOnApp': customSingleSignOnApp,
      'enterpriseApplication': enterpriseApplication,
      'galleryApplication': galleryApplication,
      'visibleToUsers': visibleToUsers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSingleSignOnApp: pulumi.decodeInput(
        map['customSingleSignOnApp'],
        pulumi.decodeBool,
      ),
      enterpriseApplication: pulumi.decodeInput(
        map['enterpriseApplication'],
        pulumi.decodeBool,
      ),
      galleryApplication: pulumi.decodeInput(
        map['galleryApplication'],
        pulumi.decodeBool,
      ),
      visibleToUsers: pulumi.decodeInput(
        map['visibleToUsers'],
        pulumi.decodeBool,
      ),
    );
  }
}
