// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServicePrincipalFeatureTag({
  /// Whether this service principal represents a custom SAML application
  required final pulumi.Input<bool> customSingleSignOn,

  /// Whether this service principal represents an Enterprise Application
  required final pulumi.Input<bool> enterprise,

  /// Whether this service principal represents a gallery application
  required final pulumi.Input<bool> gallery,

  /// Whether this app is invisible to users in My Apps and Office 365 Launcher
  required final pulumi.Input<bool> hide,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSingleSignOn': customSingleSignOn,
      'enterprise': enterprise,
      'gallery': gallery,
      'hide': hide,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSingleSignOn: pulumi.decodeInput(
        map['customSingleSignOn'],
        pulumi.decodeBool,
      ),
      enterprise: pulumi.decodeInput(map['enterprise'], pulumi.decodeBool),
      gallery: pulumi.decodeInput(map['gallery'], pulumi.decodeBool),
      hide: pulumi.decodeInput(map['hide'], pulumi.decodeBool),
    );
  }
}
