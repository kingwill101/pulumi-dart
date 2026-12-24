// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_policies_result_exclude_auth_context.dart';
import 'get_zero_trust_access_policies_result_exclude_auth_method.dart';
import 'get_zero_trust_access_policies_result_exclude_azure_ad.dart';
import 'get_zero_trust_access_policies_result_exclude_cloudflare_account_member.dart';
import 'get_zero_trust_access_policies_result_exclude_common_name.dart';
import 'get_zero_trust_access_policies_result_exclude_device_posture.dart';
import 'get_zero_trust_access_policies_result_exclude_email.dart';
import 'get_zero_trust_access_policies_result_exclude_email_domain.dart';
import 'get_zero_trust_access_policies_result_exclude_email_list.dart';
import 'get_zero_trust_access_policies_result_exclude_external_evaluation.dart';
import 'get_zero_trust_access_policies_result_exclude_geo.dart';
import 'get_zero_trust_access_policies_result_exclude_github_organization.dart';
import 'get_zero_trust_access_policies_result_exclude_group.dart';
import 'get_zero_trust_access_policies_result_exclude_gsuite.dart';
import 'get_zero_trust_access_policies_result_exclude_ip.dart';
import 'get_zero_trust_access_policies_result_exclude_ip_list.dart';
import 'get_zero_trust_access_policies_result_exclude_linked_app_token.dart';
import 'get_zero_trust_access_policies_result_exclude_login_method.dart';
import 'get_zero_trust_access_policies_result_exclude_oidc.dart';
import 'get_zero_trust_access_policies_result_exclude_okta.dart';
import 'get_zero_trust_access_policies_result_exclude_saml.dart';
import 'get_zero_trust_access_policies_result_exclude_service_token.dart';
import 'get_zero_trust_access_policies_result_exclude_service_token_tag.dart';
import 'get_zero_trust_access_policies_result_exclude_user_risk_score.dart';

class const GetZeroTrustAccessPoliciesResultExclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeAuthContext
  >
  authContext,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeAzureAd>
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeCommonName>
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeDevicePosture
  >
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeEmail>
  email,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeEmailDomain
  >
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeGeo> geo,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeGroup>
  group,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeGsuite>
  gsuite,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeIp> ip,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeIpList>
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeLoginMethod
  >
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultExcludeSaml> saml,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeServiceToken
  >
  serviceToken,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeServiceTokenTag
  >
  serviceTokenTag,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultExcludeUserRiskScore
  >
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultExcludeUserRiskScore,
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
        GetZeroTrustAccessPoliciesResultExcludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessPoliciesResultExcludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessPoliciesResultExcludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessPoliciesResultExcludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessPoliciesResultExcludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessPoliciesResultExcludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessPoliciesResultExcludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessPoliciesResultExcludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessPoliciesResultExcludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessPoliciesResultExcludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessPoliciesResultExcludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessPoliciesResultExcludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessPoliciesResultExcludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessPoliciesResultExcludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessPoliciesResultExcludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessPoliciesResultExcludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessPoliciesResultExcludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessPoliciesResultExcludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessPoliciesResultExcludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessPoliciesResultExcludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessPoliciesResultExcludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessPoliciesResultExcludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessPoliciesResultExcludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessPoliciesResultExcludeUserRiskScore.fromMap,
      ),
    );
  }
}
