// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_policies_result_include_auth_context.dart';
import 'get_zero_trust_access_policies_result_include_auth_method.dart';
import 'get_zero_trust_access_policies_result_include_azure_ad.dart';
import 'get_zero_trust_access_policies_result_include_cloudflare_account_member.dart';
import 'get_zero_trust_access_policies_result_include_common_name.dart';
import 'get_zero_trust_access_policies_result_include_device_posture.dart';
import 'get_zero_trust_access_policies_result_include_email.dart';
import 'get_zero_trust_access_policies_result_include_email_domain.dart';
import 'get_zero_trust_access_policies_result_include_email_list.dart';
import 'get_zero_trust_access_policies_result_include_external_evaluation.dart';
import 'get_zero_trust_access_policies_result_include_geo.dart';
import 'get_zero_trust_access_policies_result_include_github_organization.dart';
import 'get_zero_trust_access_policies_result_include_group.dart';
import 'get_zero_trust_access_policies_result_include_gsuite.dart';
import 'get_zero_trust_access_policies_result_include_ip.dart';
import 'get_zero_trust_access_policies_result_include_ip_list.dart';
import 'get_zero_trust_access_policies_result_include_linked_app_token.dart';
import 'get_zero_trust_access_policies_result_include_login_method.dart';
import 'get_zero_trust_access_policies_result_include_oidc.dart';
import 'get_zero_trust_access_policies_result_include_okta.dart';
import 'get_zero_trust_access_policies_result_include_saml.dart';
import 'get_zero_trust_access_policies_result_include_service_token.dart';
import 'get_zero_trust_access_policies_result_include_service_token_tag.dart';
import 'get_zero_trust_access_policies_result_include_user_risk_score.dart';

class const GetZeroTrustAccessPoliciesResultInclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeAuthContext
  >
  authContext,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeAzureAd>
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeCommonName>
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeDevicePosture
  >
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeEmail>
  email,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeEmailDomain
  >
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeGeo> geo,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeGroup>
  group,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeGsuite>
  gsuite,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeIp> ip,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeIpList>
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeLoginMethod
  >
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessPoliciesResultIncludeSaml> saml,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeServiceToken
  >
  serviceToken,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeServiceTokenTag
  >
  serviceTokenTag,
  required final pulumi.Input<
    GetZeroTrustAccessPoliciesResultIncludeUserRiskScore
  >
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPoliciesResultIncludeUserRiskScore,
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
        GetZeroTrustAccessPoliciesResultIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessPoliciesResultIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessPoliciesResultIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessPoliciesResultIncludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessPoliciesResultIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessPoliciesResultIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessPoliciesResultIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessPoliciesResultIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessPoliciesResultIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessPoliciesResultIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessPoliciesResultIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessPoliciesResultIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessPoliciesResultIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessPoliciesResultIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessPoliciesResultIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessPoliciesResultIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessPoliciesResultIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessPoliciesResultIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessPoliciesResultIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessPoliciesResultIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessPoliciesResultIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessPoliciesResultIncludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessPoliciesResultIncludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessPoliciesResultIncludeUserRiskScore.fromMap,
      ),
    );
  }
}
