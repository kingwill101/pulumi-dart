// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_policy_require_auth_context.dart';
import 'zero_trust_access_policy_require_auth_method.dart';
import 'zero_trust_access_policy_require_azure_ad.dart';
import 'zero_trust_access_policy_require_cloudflare_account_member.dart';
import 'zero_trust_access_policy_require_common_name.dart';
import 'zero_trust_access_policy_require_device_posture.dart';
import 'zero_trust_access_policy_require_email.dart';
import 'zero_trust_access_policy_require_email_domain.dart';
import 'zero_trust_access_policy_require_email_list.dart';
import 'zero_trust_access_policy_require_external_evaluation.dart';
import 'zero_trust_access_policy_require_geo.dart';
import 'zero_trust_access_policy_require_github_organization.dart';
import 'zero_trust_access_policy_require_group.dart';
import 'zero_trust_access_policy_require_gsuite.dart';
import 'zero_trust_access_policy_require_ip.dart';
import 'zero_trust_access_policy_require_ip_list.dart';
import 'zero_trust_access_policy_require_linked_app_token.dart';
import 'zero_trust_access_policy_require_login_method.dart';
import 'zero_trust_access_policy_require_oidc.dart';
import 'zero_trust_access_policy_require_okta.dart';
import 'zero_trust_access_policy_require_saml.dart';
import 'zero_trust_access_policy_require_service_token.dart';
import 'zero_trust_access_policy_require_service_token_tag.dart';
import 'zero_trust_access_policy_require_user_risk_score.dart';

class const ZeroTrustAccessPolicyRequire({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<ZeroTrustAccessPolicyRequireAuthContext?>? authContext,
  final pulumi.Input<ZeroTrustAccessPolicyRequireAuthMethod?>? authMethod,
  final pulumi.Input<ZeroTrustAccessPolicyRequireAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<ZeroTrustAccessPolicyRequireCloudflareAccountMember?>?
  cloudflareAccountMember,
  final pulumi.Input<ZeroTrustAccessPolicyRequireCommonName?>? commonName,
  final pulumi.Input<ZeroTrustAccessPolicyRequireDevicePosture?>? devicePosture,
  final pulumi.Input<ZeroTrustAccessPolicyRequireEmail?>? email,
  final pulumi.Input<ZeroTrustAccessPolicyRequireEmailDomain?>? emailDomain,
  final pulumi.Input<ZeroTrustAccessPolicyRequireEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<ZeroTrustAccessPolicyRequireExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<ZeroTrustAccessPolicyRequireGeo?>? geo,
  final pulumi.Input<ZeroTrustAccessPolicyRequireGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<ZeroTrustAccessPolicyRequireGroup?>? group,
  final pulumi.Input<ZeroTrustAccessPolicyRequireGsuite?>? gsuite,
  final pulumi.Input<ZeroTrustAccessPolicyRequireIp?>? ip,
  final pulumi.Input<ZeroTrustAccessPolicyRequireIpList?>? ipList,
  final pulumi.Input<ZeroTrustAccessPolicyRequireLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<ZeroTrustAccessPolicyRequireLoginMethod?>? loginMethod,
  final pulumi.Input<ZeroTrustAccessPolicyRequireOidc?>? oidc,
  final pulumi.Input<ZeroTrustAccessPolicyRequireOkta?>? okta,
  final pulumi.Input<ZeroTrustAccessPolicyRequireSaml?>? saml,
  final pulumi.Input<ZeroTrustAccessPolicyRequireServiceToken?>? serviceToken,
  final pulumi.Input<ZeroTrustAccessPolicyRequireServiceTokenTag?>?
  serviceTokenTag,
  final pulumi.Input<ZeroTrustAccessPolicyRequireUserRiskScore?>? userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'cloudflareAccountMember':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyRequireUserRiskScore,
            Map<String, dynamic>
          >(userRiskScore, (value) => value.toMap()),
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
        ZeroTrustAccessPolicyRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        ZeroTrustAccessPolicyRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        ZeroTrustAccessPolicyRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeOptionalObjectInput(
        map['cloudflareAccountMember'],
        ZeroTrustAccessPolicyRequireCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        ZeroTrustAccessPolicyRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        ZeroTrustAccessPolicyRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        ZeroTrustAccessPolicyRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        ZeroTrustAccessPolicyRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        ZeroTrustAccessPolicyRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        ZeroTrustAccessPolicyRequireExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        ZeroTrustAccessPolicyRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        ZeroTrustAccessPolicyRequireGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        ZeroTrustAccessPolicyRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        ZeroTrustAccessPolicyRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        ZeroTrustAccessPolicyRequireIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        ZeroTrustAccessPolicyRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        ZeroTrustAccessPolicyRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        ZeroTrustAccessPolicyRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        ZeroTrustAccessPolicyRequireOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        ZeroTrustAccessPolicyRequireOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        ZeroTrustAccessPolicyRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        ZeroTrustAccessPolicyRequireServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeOptionalObjectInput(
        map['serviceTokenTag'],
        ZeroTrustAccessPolicyRequireServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeOptionalObjectInput(
        map['userRiskScore'],
        ZeroTrustAccessPolicyRequireUserRiskScore.fromMap,
      ),
    );
  }
}
