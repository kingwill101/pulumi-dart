// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_policies_result_require_auth_context.dart';
import 'get_zero_trust_access_policies_result_require_auth_method.dart';
import 'get_zero_trust_access_policies_result_require_azure_ad.dart';
import 'get_zero_trust_access_policies_result_require_cloudflare_account_member.dart';
import 'get_zero_trust_access_policies_result_require_common_name.dart';
import 'get_zero_trust_access_policies_result_require_device_posture.dart';
import 'get_zero_trust_access_policies_result_require_email.dart';
import 'get_zero_trust_access_policies_result_require_email_domain.dart';
import 'get_zero_trust_access_policies_result_require_email_list.dart';
import 'get_zero_trust_access_policies_result_require_external_evaluation.dart';
import 'get_zero_trust_access_policies_result_require_geo.dart';
import 'get_zero_trust_access_policies_result_require_github_organization.dart';
import 'get_zero_trust_access_policies_result_require_group.dart';
import 'get_zero_trust_access_policies_result_require_gsuite.dart';
import 'get_zero_trust_access_policies_result_require_ip.dart';
import 'get_zero_trust_access_policies_result_require_ip_list.dart';
import 'get_zero_trust_access_policies_result_require_linked_app_token.dart';
import 'get_zero_trust_access_policies_result_require_login_method.dart';
import 'get_zero_trust_access_policies_result_require_oidc.dart';
import 'get_zero_trust_access_policies_result_require_okta.dart';
import 'get_zero_trust_access_policies_result_require_saml.dart';
import 'get_zero_trust_access_policies_result_require_service_token.dart';
import 'get_zero_trust_access_policies_result_require_service_token_tag.dart';
import 'get_zero_trust_access_policies_result_require_user_risk_score.dart';

class const GetZeroTrustAccessPoliciesResultRequire({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireAuthContext
  >
  authContext,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireAzureAd>
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireCommonName>
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireDevicePosture
  >
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireEmail>
  email,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireEmailDomain
  >
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireGeo> geo,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireGroup>
  group,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireGsuite>
  gsuite,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireIp> ip,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireIpList>
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireLoginMethod
  >
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultRequireSaml> saml,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireServiceToken
  >
  serviceToken,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireServiceTokenTag
  >
  serviceTokenTag,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultRequireUserRiskScore
  >
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultRequireUserRiskScore,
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
        GetZeroTrustAccessPoliciesResultRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessPoliciesResultRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessPoliciesResultRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessPoliciesResultRequireCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessPoliciesResultRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessPoliciesResultRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessPoliciesResultRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessPoliciesResultRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessPoliciesResultRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessPoliciesResultRequireExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessPoliciesResultRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessPoliciesResultRequireGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessPoliciesResultRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessPoliciesResultRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessPoliciesResultRequireIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessPoliciesResultRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessPoliciesResultRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessPoliciesResultRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessPoliciesResultRequireOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessPoliciesResultRequireOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessPoliciesResultRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessPoliciesResultRequireServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessPoliciesResultRequireServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessPoliciesResultRequireUserRiskScore.fromMap,
      ),
    );
  }
}
