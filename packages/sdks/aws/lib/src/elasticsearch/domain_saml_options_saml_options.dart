// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_saml_options_saml_options_idp.dart';

class const DomainSamlOptionsSamlOptions({
  /// Whether SAML authentication is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Information from your identity provider.
  final pulumi.Input<DomainSamlOptionsSamlOptionsIdp?>? idp,

  /// This backend role from the SAML IdP receives full permissions to the cluster, equivalent to a new master user.
  final pulumi.Input<String?>? masterBackendRole,

  /// This username from the SAML IdP receives full permissions to the cluster, equivalent to a new master user.
  final pulumi.Input<String?>? masterUserName,

  /// Element of the SAML assertion to use for backend roles. Default is roles.
  final pulumi.Input<String?>? rolesKey,

  /// Duration of a session in minutes after a user logs in. Default is 60. Maximum value is 1,440.
  final pulumi.Input<int?>? sessionTimeoutMinutes,

  /// Custom SAML attribute to use for user names. Default is an empty string - `""`. This will cause Elasticsearch to use the `NameID` element of the `Subject`, which is the default location for name identifiers in the SAML specification.
  final pulumi.Input<String?>? subjectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'idp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainSamlOptionsSamlOptionsIdp,
            Map<String, dynamic>
          >(idp, (value) => value.toMap()),
      'masterBackendRole': ?masterBackendRole,
      'masterUserName': ?masterUserName,
      'rolesKey': ?rolesKey,
      'sessionTimeoutMinutes': ?sessionTimeoutMinutes,
      'subjectKey': ?subjectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      idp: pulumi.decodeOptionalObjectInput(
        map['idp'],
        DomainSamlOptionsSamlOptionsIdp.fromMap,
      ),
      masterBackendRole: pulumi.decodeOptionalInput(
        map['masterBackendRole'],
        pulumi.decodeString,
      ),
      masterUserName: pulumi.decodeOptionalInput(
        map['masterUserName'],
        pulumi.decodeString,
      ),
      rolesKey: pulumi.decodeOptionalInput(
        map['rolesKey'],
        pulumi.decodeString,
      ),
      sessionTimeoutMinutes: pulumi.decodeOptionalInput(
        map['sessionTimeoutMinutes'],
        pulumi.decodeInt,
      ),
      subjectKey: pulumi.decodeOptionalInput(
        map['subjectKey'],
        pulumi.decodeString,
      ),
    );
  }
}
