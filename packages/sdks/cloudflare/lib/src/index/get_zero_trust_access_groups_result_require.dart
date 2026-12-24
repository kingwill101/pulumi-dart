// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_groups_result_require_auth_context.dart';
import 'get_zero_trust_access_groups_result_require_auth_method.dart';
import 'get_zero_trust_access_groups_result_require_azure_ad.dart';
import 'get_zero_trust_access_groups_result_require_cloudflare_account_member.dart';
import 'get_zero_trust_access_groups_result_require_common_name.dart';
import 'get_zero_trust_access_groups_result_require_device_posture.dart';
import 'get_zero_trust_access_groups_result_require_email.dart';
import 'get_zero_trust_access_groups_result_require_email_domain.dart';
import 'get_zero_trust_access_groups_result_require_email_list.dart';
import 'get_zero_trust_access_groups_result_require_external_evaluation.dart';
import 'get_zero_trust_access_groups_result_require_geo.dart';
import 'get_zero_trust_access_groups_result_require_github_organization.dart';
import 'get_zero_trust_access_groups_result_require_group.dart';
import 'get_zero_trust_access_groups_result_require_gsuite.dart';
import 'get_zero_trust_access_groups_result_require_ip.dart';
import 'get_zero_trust_access_groups_result_require_ip_list.dart';
import 'get_zero_trust_access_groups_result_require_linked_app_token.dart';
import 'get_zero_trust_access_groups_result_require_login_method.dart';
import 'get_zero_trust_access_groups_result_require_oidc.dart';
import 'get_zero_trust_access_groups_result_require_okta.dart';
import 'get_zero_trust_access_groups_result_require_saml.dart';
import 'get_zero_trust_access_groups_result_require_service_token.dart';
import 'get_zero_trust_access_groups_result_require_service_token_tag.dart';
import 'get_zero_trust_access_groups_result_require_user_risk_score.dart';

class const GetZeroTrustAccessGroupsResultRequire({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireAuthContext>
  authContext,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireAzureAd>
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultRequireCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireCommonName>
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultRequireDevicePosture
  >
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireEmail> email,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireEmailDomain>
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultRequireExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireGeo> geo,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultRequireGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireGroup> group,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireGsuite>
  gsuite,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireIp> ip,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireIpList>
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultRequireLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireLoginMethod>
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireSaml> saml,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultRequireServiceToken>
  serviceToken,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultRequireServiceTokenTag
  >
  serviceTokenTag,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultRequireUserRiskScore
  >
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultRequireUserRiskScore,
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
        GetZeroTrustAccessGroupsResultRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessGroupsResultRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessGroupsResultRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessGroupsResultRequireCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessGroupsResultRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessGroupsResultRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessGroupsResultRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessGroupsResultRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessGroupsResultRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessGroupsResultRequireExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessGroupsResultRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessGroupsResultRequireGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessGroupsResultRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessGroupsResultRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessGroupsResultRequireIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessGroupsResultRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessGroupsResultRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessGroupsResultRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessGroupsResultRequireOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessGroupsResultRequireOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessGroupsResultRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessGroupsResultRequireServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessGroupsResultRequireServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessGroupsResultRequireUserRiskScore.fromMap,
      ),
    );
  }
}
