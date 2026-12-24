// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationFeatureTag({
  /// Whether this application represents a custom SAML application for linked service principals. Enabling this will assign the `WindowsAzureActiveDirectoryCustomSingleSignOnApplication` tag. Defaults to `false`.
  final pulumi.Input<bool?>? customSingleSignOn,

  /// Whether this application represents an Enterprise Application for linked service principals. Enabling this will assign the `WindowsAzureActiveDirectoryIntegratedApp` tag. Defaults to `false`.
  final pulumi.Input<bool?>? enterprise,

  /// Whether this application represents a gallery application for linked service principals. Enabling this will assign the `WindowsAzureActiveDirectoryGalleryApplicationNonPrimaryV1` tag. Defaults to `false`.
  final pulumi.Input<bool?>? gallery,

  /// Whether this app is invisible to users in My Apps and Office 365 Launcher. Enabling this will assign the `HideApp` tag. Defaults to `false`.
  final pulumi.Input<bool?>? hide,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSingleSignOn': ?customSingleSignOn,
      'enterprise': ?enterprise,
      'gallery': ?gallery,
      'hide': ?hide,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSingleSignOn: pulumi.decodeOptionalInput(
        map['customSingleSignOn'],
        pulumi.decodeBool,
      ),
      enterprise: pulumi.decodeOptionalInput(
        map['enterprise'],
        pulumi.decodeBool,
      ),
      gallery: pulumi.decodeOptionalInput(map['gallery'], pulumi.decodeBool),
      hide: pulumi.decodeOptionalInput(map['hide'], pulumi.decodeBool),
    );
  }
}
