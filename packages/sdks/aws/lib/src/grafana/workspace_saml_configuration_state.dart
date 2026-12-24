// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkspaceSamlConfiguration resources.
class const WorkspaceSamlConfigurationState({
  /// Admin role values.
  final pulumi.Input<List<String>?>? adminRoleValues,

  /// Allowed organizations.
  final pulumi.Input<List<String>?>? allowedOrganizations,

  /// Editor role values.
  final pulumi.Input<List<String>?>? editorRoleValues,

  /// Email assertion.
  final pulumi.Input<String?>? emailAssertion,

  /// Groups assertion.
  final pulumi.Input<String?>? groupsAssertion,

  /// IDP Metadata URL. Note that either `idpMetadataUrl` or `idpMetadataXml` (but not both) must be specified.
  final pulumi.Input<String?>? idpMetadataUrl,

  /// IDP Metadata XML. Note that either `idpMetadataUrl` or `idpMetadataXml` (but not both) must be specified.
  final pulumi.Input<String?>? idpMetadataXml,

  /// Login assertion.
  final pulumi.Input<String?>? loginAssertion,

  /// Login validity duration.
  final pulumi.Input<int?>? loginValidityDuration,

  /// Name assertion.
  final pulumi.Input<String?>? nameAssertion,

  /// Org assertion.
  final pulumi.Input<String?>? orgAssertion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Role assertion.
  final pulumi.Input<String?>? roleAssertion,

  /// Status of the SAML configuration.
  final pulumi.Input<String?>? status,

  /// Workspace ID.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminRoleValues': ?adminRoleValues,
      'allowedOrganizations': ?allowedOrganizations,
      'editorRoleValues': ?editorRoleValues,
      'emailAssertion': ?emailAssertion,
      'groupsAssertion': ?groupsAssertion,
      'idpMetadataUrl': ?idpMetadataUrl,
      'idpMetadataXml': ?idpMetadataXml,
      'loginAssertion': ?loginAssertion,
      'loginValidityDuration': ?loginValidityDuration,
      'nameAssertion': ?nameAssertion,
      'orgAssertion': ?orgAssertion,
      'region': ?region,
      'roleAssertion': ?roleAssertion,
      'status': ?status,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminRoleValues: pulumi.decodeOptionalInput(
        map['adminRoleValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedOrganizations: pulumi.decodeOptionalInput(
        map['allowedOrganizations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      editorRoleValues: pulumi.decodeOptionalInput(
        map['editorRoleValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailAssertion: pulumi.decodeOptionalInput(
        map['emailAssertion'],
        pulumi.decodeString,
      ),
      groupsAssertion: pulumi.decodeOptionalInput(
        map['groupsAssertion'],
        pulumi.decodeString,
      ),
      idpMetadataUrl: pulumi.decodeOptionalInput(
        map['idpMetadataUrl'],
        pulumi.decodeString,
      ),
      idpMetadataXml: pulumi.decodeOptionalInput(
        map['idpMetadataXml'],
        pulumi.decodeString,
      ),
      loginAssertion: pulumi.decodeOptionalInput(
        map['loginAssertion'],
        pulumi.decodeString,
      ),
      loginValidityDuration: pulumi.decodeOptionalInput(
        map['loginValidityDuration'],
        pulumi.decodeInt,
      ),
      nameAssertion: pulumi.decodeOptionalInput(
        map['nameAssertion'],
        pulumi.decodeString,
      ),
      orgAssertion: pulumi.decodeOptionalInput(
        map['orgAssertion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleAssertion: pulumi.decodeOptionalInput(
        map['roleAssertion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
