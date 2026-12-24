// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_application_policy_require_auth_context.dart';
import 'access_application_policy_require_auth_method.dart';
import 'access_application_policy_require_azure_ad.dart';
import 'access_application_policy_require_common_name.dart';
import 'access_application_policy_require_device_posture.dart';
import 'access_application_policy_require_email.dart';
import 'access_application_policy_require_email_domain.dart';
import 'access_application_policy_require_email_list.dart';
import 'access_application_policy_require_external_evaluation.dart';
import 'access_application_policy_require_geo.dart';
import 'access_application_policy_require_github_organization.dart';
import 'access_application_policy_require_group.dart';
import 'access_application_policy_require_gsuite.dart';
import 'access_application_policy_require_ip.dart';
import 'access_application_policy_require_ip_list.dart';
import 'access_application_policy_require_linked_app_token.dart';
import 'access_application_policy_require_login_method.dart';
import 'access_application_policy_require_oidc.dart';
import 'access_application_policy_require_okta.dart';
import 'access_application_policy_require_saml.dart';
import 'access_application_policy_require_service_token.dart';

class const AccessApplicationPolicyRequire({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<AccessApplicationPolicyRequireAuthContext?>? authContext,
  final pulumi.Input<AccessApplicationPolicyRequireAuthMethod?>? authMethod,
  final pulumi.Input<AccessApplicationPolicyRequireAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<AccessApplicationPolicyRequireCommonName?>? commonName,
  final pulumi.Input<AccessApplicationPolicyRequireDevicePosture?>?
  devicePosture,
  final pulumi.Input<AccessApplicationPolicyRequireEmail?>? email,
  final pulumi.Input<AccessApplicationPolicyRequireEmailDomain?>? emailDomain,
  final pulumi.Input<AccessApplicationPolicyRequireEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<AccessApplicationPolicyRequireExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<AccessApplicationPolicyRequireGeo?>? geo,
  final pulumi.Input<AccessApplicationPolicyRequireGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<AccessApplicationPolicyRequireGroup?>? group,
  final pulumi.Input<AccessApplicationPolicyRequireGsuite?>? gsuite,
  final pulumi.Input<AccessApplicationPolicyRequireIp?>? ip,
  final pulumi.Input<AccessApplicationPolicyRequireIpList?>? ipList,
  final pulumi.Input<AccessApplicationPolicyRequireLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<AccessApplicationPolicyRequireLoginMethod?>? loginMethod,
  final pulumi.Input<AccessApplicationPolicyRequireOidc?>? oidc,
  final pulumi.Input<AccessApplicationPolicyRequireOkta?>? okta,
  final pulumi.Input<AccessApplicationPolicyRequireSaml?>? saml,
  final pulumi.Input<AccessApplicationPolicyRequireServiceToken?>? serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyRequireServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anyValidServiceToken: pulumi.decodeOptionalInput(
        map['anyValidServiceToken'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      authContext: pulumi.decodeOptionalObjectInput(
        map['authContext'],
        AccessApplicationPolicyRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        AccessApplicationPolicyRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        AccessApplicationPolicyRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        AccessApplicationPolicyRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        AccessApplicationPolicyRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        AccessApplicationPolicyRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        AccessApplicationPolicyRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        AccessApplicationPolicyRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        AccessApplicationPolicyRequireExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        AccessApplicationPolicyRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        AccessApplicationPolicyRequireGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        AccessApplicationPolicyRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        AccessApplicationPolicyRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        AccessApplicationPolicyRequireIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        AccessApplicationPolicyRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        AccessApplicationPolicyRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        AccessApplicationPolicyRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        AccessApplicationPolicyRequireOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        AccessApplicationPolicyRequireOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        AccessApplicationPolicyRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        AccessApplicationPolicyRequireServiceToken.fromMap,
      ),
    );
  }
}
