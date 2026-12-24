// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_groups_result_include_auth_context.dart';
import 'get_zero_trust_access_groups_result_include_auth_method.dart';
import 'get_zero_trust_access_groups_result_include_azure_ad.dart';
import 'get_zero_trust_access_groups_result_include_cloudflare_account_member.dart';
import 'get_zero_trust_access_groups_result_include_common_name.dart';
import 'get_zero_trust_access_groups_result_include_device_posture.dart';
import 'get_zero_trust_access_groups_result_include_email.dart';
import 'get_zero_trust_access_groups_result_include_email_domain.dart';
import 'get_zero_trust_access_groups_result_include_email_list.dart';
import 'get_zero_trust_access_groups_result_include_external_evaluation.dart';
import 'get_zero_trust_access_groups_result_include_geo.dart';
import 'get_zero_trust_access_groups_result_include_github_organization.dart';
import 'get_zero_trust_access_groups_result_include_group.dart';
import 'get_zero_trust_access_groups_result_include_gsuite.dart';
import 'get_zero_trust_access_groups_result_include_ip.dart';
import 'get_zero_trust_access_groups_result_include_ip_list.dart';
import 'get_zero_trust_access_groups_result_include_linked_app_token.dart';
import 'get_zero_trust_access_groups_result_include_login_method.dart';
import 'get_zero_trust_access_groups_result_include_oidc.dart';
import 'get_zero_trust_access_groups_result_include_okta.dart';
import 'get_zero_trust_access_groups_result_include_saml.dart';
import 'get_zero_trust_access_groups_result_include_service_token.dart';
import 'get_zero_trust_access_groups_result_include_service_token_tag.dart';
import 'get_zero_trust_access_groups_result_include_user_risk_score.dart';

class const GetZeroTrustAccessGroupsResultInclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeAuthContext>
  authContext,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeAzureAd>
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIncludeCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeCommonName>
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIncludeDevicePosture
  >
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeEmail> email,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeEmailDomain>
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIncludeExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeGeo> geo,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIncludeGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeGroup> group,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeGsuite>
  gsuite,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeIp> ip,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeIpList>
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIncludeLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeLoginMethod>
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeSaml> saml,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIncludeServiceToken>
  serviceToken,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIncludeServiceTokenTag
  >
  serviceTokenTag,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIncludeUserRiskScore
  >
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIncludeUserRiskScore,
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
        GetZeroTrustAccessGroupsResultIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessGroupsResultIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessGroupsResultIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessGroupsResultIncludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessGroupsResultIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessGroupsResultIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessGroupsResultIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessGroupsResultIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessGroupsResultIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessGroupsResultIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessGroupsResultIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessGroupsResultIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessGroupsResultIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessGroupsResultIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessGroupsResultIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessGroupsResultIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessGroupsResultIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessGroupsResultIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessGroupsResultIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessGroupsResultIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessGroupsResultIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessGroupsResultIncludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessGroupsResultIncludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessGroupsResultIncludeUserRiskScore.fromMap,
      ),
    );
  }
}
