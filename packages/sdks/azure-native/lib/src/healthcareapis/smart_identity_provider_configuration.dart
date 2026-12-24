// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'smart_identity_provider_application.dart';

/// An object to configure an identity provider for use with SMART on FHIR authentication.
class const SmartIdentityProviderConfiguration({
  /// The array of identity provider applications for SMART on FHIR authentication.
  final pulumi.Input<List<SmartIdentityProviderApplication>?>? applications,

  /// The identity provider token authority also known as the token issuing authority.
  final pulumi.Input<String?>? authority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applications':
          ?pulumi.Input.mapOptionalInputValue<
            List<SmartIdentityProviderApplication>,
            List<Map<String, dynamic>>
          >(
            applications,
            (value) =>
                pulumi.Input.encodeList<
                  SmartIdentityProviderApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authority': ?authority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applications: pulumi.decodeOptionalInput(
        map['applications'],
        (value) => pulumi.decodeObjectList(
          value,
          SmartIdentityProviderApplication.fromMap,
        ),
      ),
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
    );
  }
}
