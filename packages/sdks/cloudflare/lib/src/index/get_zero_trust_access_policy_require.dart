// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_policy_require_auth_context.dart';
import 'get_zero_trust_access_policy_require_auth_method.dart';
import 'get_zero_trust_access_policy_require_azure_ad.dart';
import 'get_zero_trust_access_policy_require_cloudflare_account_member.dart';
import 'get_zero_trust_access_policy_require_common_name.dart';
import 'get_zero_trust_access_policy_require_device_posture.dart';
import 'get_zero_trust_access_policy_require_email.dart';
import 'get_zero_trust_access_policy_require_email_domain.dart';
import 'get_zero_trust_access_policy_require_email_list.dart';
import 'get_zero_trust_access_policy_require_external_evaluation.dart';
import 'get_zero_trust_access_policy_require_geo.dart';
import 'get_zero_trust_access_policy_require_github_organization.dart';
import 'get_zero_trust_access_policy_require_group.dart';
import 'get_zero_trust_access_policy_require_gsuite.dart';
import 'get_zero_trust_access_policy_require_ip.dart';
import 'get_zero_trust_access_policy_require_ip_list.dart';
import 'get_zero_trust_access_policy_require_linked_app_token.dart';
import 'get_zero_trust_access_policy_require_login_method.dart';
import 'get_zero_trust_access_policy_require_oidc.dart';
import 'get_zero_trust_access_policy_require_okta.dart';
import 'get_zero_trust_access_policy_require_saml.dart';
import 'get_zero_trust_access_policy_require_service_token.dart';
import 'get_zero_trust_access_policy_require_service_token_tag.dart';
import 'get_zero_trust_access_policy_require_user_risk_score.dart';

class const GetZeroTrustAccessPolicyRequire({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireAuthContext>
  authContext,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireAzureAd> azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessPolicyRequireCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireCommonName>
  commonName,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireDevicePosture>
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireEmail> email,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireEmailDomain>
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireExternalEvaluation>
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireGeo> geo,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireGithubOrganization>
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireGroup> group,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireGsuite> gsuite,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireIp> ip,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireIpList> ipList,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireLinkedAppToken>
  linkedAppToken,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireLoginMethod>
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireSaml> saml,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireServiceToken>
  serviceToken,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireServiceTokenTag>
  serviceTokenTag,
  required final pulumi.Input<GetZeroTrustAccessPolicyRequireUserRiskScore>
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyRequireUserRiskScore,
            Map<String, dynamic>
          >(userRiskScore, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anyValidServiceToken: pulumi.decodeInput(
        map['anyValidServiceToken'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      authContext: pulumi.decodeObjectInput(
        map['authContext'],
        GetZeroTrustAccessPolicyRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessPolicyRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessPolicyRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessPolicyRequireCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessPolicyRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessPolicyRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessPolicyRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessPolicyRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessPolicyRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessPolicyRequireExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessPolicyRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessPolicyRequireGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessPolicyRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessPolicyRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessPolicyRequireIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessPolicyRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessPolicyRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessPolicyRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessPolicyRequireOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessPolicyRequireOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessPolicyRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessPolicyRequireServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessPolicyRequireServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessPolicyRequireUserRiskScore.fromMap,
      ),
    );
  }
}
