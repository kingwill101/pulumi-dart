// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_policy_require_auth_context.dart';
import 'zero_trust_access_application_policy_require_auth_method.dart';
import 'zero_trust_access_application_policy_require_azure_ad.dart';
import 'zero_trust_access_application_policy_require_common_name.dart';
import 'zero_trust_access_application_policy_require_device_posture.dart';
import 'zero_trust_access_application_policy_require_email.dart';
import 'zero_trust_access_application_policy_require_email_domain.dart';
import 'zero_trust_access_application_policy_require_email_list.dart';
import 'zero_trust_access_application_policy_require_external_evaluation.dart';
import 'zero_trust_access_application_policy_require_geo.dart';
import 'zero_trust_access_application_policy_require_github_organization.dart';
import 'zero_trust_access_application_policy_require_group.dart';
import 'zero_trust_access_application_policy_require_gsuite.dart';
import 'zero_trust_access_application_policy_require_ip.dart';
import 'zero_trust_access_application_policy_require_ip_list.dart';
import 'zero_trust_access_application_policy_require_linked_app_token.dart';
import 'zero_trust_access_application_policy_require_login_method.dart';
import 'zero_trust_access_application_policy_require_oidc.dart';
import 'zero_trust_access_application_policy_require_okta.dart';
import 'zero_trust_access_application_policy_require_saml.dart';
import 'zero_trust_access_application_policy_require_service_token.dart';

class const ZeroTrustAccessApplicationPolicyRequire({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireAuthContext?>?
  authContext,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireAuthMethod?>?
  authMethod,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireCommonName?>?
  commonName,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireDevicePosture?>?
  devicePosture,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireEmail?>? email,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireEmailDomain?>?
  emailDomain,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireEmailList?>?
  emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<
    ZeroTrustAccessApplicationPolicyRequireExternalEvaluation?
  >?
  externalEvaluation,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireGeo?>? geo,
  final pulumi.Input<
    ZeroTrustAccessApplicationPolicyRequireGithubOrganization?
  >?
  githubOrganization,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireGroup?>? group,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireGsuite?>? gsuite,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireIp?>? ip,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireIpList?>? ipList,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireLoginMethod?>?
  loginMethod,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireOidc?>? oidc,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireOkta?>? okta,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireSaml?>? saml,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyRequireServiceToken?>?
  serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyRequireServiceToken,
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
        ZeroTrustAccessApplicationPolicyRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        ZeroTrustAccessApplicationPolicyRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        ZeroTrustAccessApplicationPolicyRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        ZeroTrustAccessApplicationPolicyRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        ZeroTrustAccessApplicationPolicyRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        ZeroTrustAccessApplicationPolicyRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        ZeroTrustAccessApplicationPolicyRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        ZeroTrustAccessApplicationPolicyRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        ZeroTrustAccessApplicationPolicyRequireExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        ZeroTrustAccessApplicationPolicyRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        ZeroTrustAccessApplicationPolicyRequireGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        ZeroTrustAccessApplicationPolicyRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        ZeroTrustAccessApplicationPolicyRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        ZeroTrustAccessApplicationPolicyRequireIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        ZeroTrustAccessApplicationPolicyRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        ZeroTrustAccessApplicationPolicyRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        ZeroTrustAccessApplicationPolicyRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        ZeroTrustAccessApplicationPolicyRequireOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        ZeroTrustAccessApplicationPolicyRequireOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        ZeroTrustAccessApplicationPolicyRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        ZeroTrustAccessApplicationPolicyRequireServiceToken.fromMap,
      ),
    );
  }
}
