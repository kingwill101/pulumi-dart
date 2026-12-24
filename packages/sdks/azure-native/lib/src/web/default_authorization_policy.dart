// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_principals.dart';

/// The configuration settings of the Azure Active Directory default authorization policy.
class const DefaultAuthorizationPolicy({
  /// The configuration settings of the Azure Active Directory allowed applications.
  final pulumi.Input<List<String>?>? allowedApplications,

  /// The configuration settings of the Azure Active Directory allowed principals.
  final pulumi.Input<AllowedPrincipals?>? allowedPrincipals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedApplications': ?allowedApplications,
      'allowedPrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            AllowedPrincipals,
            Map<String, dynamic>
          >(allowedPrincipals, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedApplications: pulumi.decodeOptionalInput(
        map['allowedApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedPrincipals: pulumi.decodeOptionalObjectInput(
        map['allowedPrincipals'],
        AllowedPrincipals.fromMap,
      ),
    );
  }
}
