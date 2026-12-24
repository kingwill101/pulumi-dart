// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_policy_exclude_auth_context.dart';
import 'get_zero_trust_access_policy_exclude_auth_method.dart';
import 'get_zero_trust_access_policy_exclude_azure_ad.dart';
import 'get_zero_trust_access_policy_exclude_cloudflare_account_member.dart';
import 'get_zero_trust_access_policy_exclude_common_name.dart';
import 'get_zero_trust_access_policy_exclude_device_posture.dart';
import 'get_zero_trust_access_policy_exclude_email.dart';
import 'get_zero_trust_access_policy_exclude_email_domain.dart';
import 'get_zero_trust_access_policy_exclude_email_list.dart';
import 'get_zero_trust_access_policy_exclude_external_evaluation.dart';
import 'get_zero_trust_access_policy_exclude_geo.dart';
import 'get_zero_trust_access_policy_exclude_github_organization.dart';
import 'get_zero_trust_access_policy_exclude_group.dart';
import 'get_zero_trust_access_policy_exclude_gsuite.dart';
import 'get_zero_trust_access_policy_exclude_ip.dart';
import 'get_zero_trust_access_policy_exclude_ip_list.dart';
import 'get_zero_trust_access_policy_exclude_linked_app_token.dart';
import 'get_zero_trust_access_policy_exclude_login_method.dart';
import 'get_zero_trust_access_policy_exclude_oidc.dart';
import 'get_zero_trust_access_policy_exclude_okta.dart';
import 'get_zero_trust_access_policy_exclude_saml.dart';
import 'get_zero_trust_access_policy_exclude_service_token.dart';
import 'get_zero_trust_access_policy_exclude_service_token_tag.dart';
import 'get_zero_trust_access_policy_exclude_user_risk_score.dart';

class const GetZeroTrustAccessPolicyExclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeAuthContext>
  authContext,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeAzureAd> azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessPolicyExcludeCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeCommonName>
  commonName,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeDevicePosture>
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeEmail> email,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeEmailDomain>
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeExternalEvaluation>
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeGeo> geo,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeGithubOrganization>
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeGroup> group,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeGsuite> gsuite,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeIp> ip,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeIpList> ipList,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeLinkedAppToken>
  linkedAppToken,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeLoginMethod>
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeSaml> saml,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeServiceToken>
  serviceToken,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeServiceTokenTag>
  serviceTokenTag,
  required final pulumi.Input<GetZeroTrustAccessPolicyExcludeUserRiskScore>
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyExcludeUserRiskScore,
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
        GetZeroTrustAccessPolicyExcludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessPolicyExcludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessPolicyExcludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessPolicyExcludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessPolicyExcludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessPolicyExcludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessPolicyExcludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessPolicyExcludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessPolicyExcludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessPolicyExcludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessPolicyExcludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessPolicyExcludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessPolicyExcludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessPolicyExcludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessPolicyExcludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessPolicyExcludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessPolicyExcludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessPolicyExcludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessPolicyExcludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessPolicyExcludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessPolicyExcludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessPolicyExcludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessPolicyExcludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessPolicyExcludeUserRiskScore.fromMap,
      ),
    );
  }
}
