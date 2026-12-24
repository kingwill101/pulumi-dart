// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_policy_include_auth_context.dart';
import 'get_zero_trust_access_policy_include_auth_method.dart';
import 'get_zero_trust_access_policy_include_azure_ad.dart';
import 'get_zero_trust_access_policy_include_cloudflare_account_member.dart';
import 'get_zero_trust_access_policy_include_common_name.dart';
import 'get_zero_trust_access_policy_include_device_posture.dart';
import 'get_zero_trust_access_policy_include_email.dart';
import 'get_zero_trust_access_policy_include_email_domain.dart';
import 'get_zero_trust_access_policy_include_email_list.dart';
import 'get_zero_trust_access_policy_include_external_evaluation.dart';
import 'get_zero_trust_access_policy_include_geo.dart';
import 'get_zero_trust_access_policy_include_github_organization.dart';
import 'get_zero_trust_access_policy_include_group.dart';
import 'get_zero_trust_access_policy_include_gsuite.dart';
import 'get_zero_trust_access_policy_include_ip.dart';
import 'get_zero_trust_access_policy_include_ip_list.dart';
import 'get_zero_trust_access_policy_include_linked_app_token.dart';
import 'get_zero_trust_access_policy_include_login_method.dart';
import 'get_zero_trust_access_policy_include_oidc.dart';
import 'get_zero_trust_access_policy_include_okta.dart';
import 'get_zero_trust_access_policy_include_saml.dart';
import 'get_zero_trust_access_policy_include_service_token.dart';
import 'get_zero_trust_access_policy_include_service_token_tag.dart';
import 'get_zero_trust_access_policy_include_user_risk_score.dart';

class const GetZeroTrustAccessPolicyInclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeAuthContext>
  authContext,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeAzureAd> azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessPolicyIncludeCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeCommonName>
  commonName,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeDevicePosture>
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeEmail> email,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeEmailDomain>
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeExternalEvaluation>
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeGeo> geo,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeGithubOrganization>
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeGroup> group,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeGsuite> gsuite,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeIp> ip,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeIpList> ipList,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeLinkedAppToken>
  linkedAppToken,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeLoginMethod>
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeSaml> saml,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeServiceToken>
  serviceToken,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeServiceTokenTag>
  serviceTokenTag,
  required final pulumi.Input<GetZeroTrustAccessPolicyIncludeUserRiskScore>
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyIncludeUserRiskScore,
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
        GetZeroTrustAccessPolicyIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessPolicyIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessPolicyIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessPolicyIncludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessPolicyIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessPolicyIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessPolicyIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessPolicyIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessPolicyIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessPolicyIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessPolicyIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessPolicyIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessPolicyIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessPolicyIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessPolicyIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessPolicyIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessPolicyIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessPolicyIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessPolicyIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessPolicyIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessPolicyIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessPolicyIncludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessPolicyIncludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessPolicyIncludeUserRiskScore.fromMap,
      ),
    );
  }
}
