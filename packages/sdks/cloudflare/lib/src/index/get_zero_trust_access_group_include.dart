// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_group_include_auth_context.dart';
import 'get_zero_trust_access_group_include_auth_method.dart';
import 'get_zero_trust_access_group_include_azure_ad.dart';
import 'get_zero_trust_access_group_include_cloudflare_account_member.dart';
import 'get_zero_trust_access_group_include_common_name.dart';
import 'get_zero_trust_access_group_include_device_posture.dart';
import 'get_zero_trust_access_group_include_email.dart';
import 'get_zero_trust_access_group_include_email_domain.dart';
import 'get_zero_trust_access_group_include_email_list.dart';
import 'get_zero_trust_access_group_include_external_evaluation.dart';
import 'get_zero_trust_access_group_include_geo.dart';
import 'get_zero_trust_access_group_include_github_organization.dart';
import 'get_zero_trust_access_group_include_group.dart';
import 'get_zero_trust_access_group_include_gsuite.dart';
import 'get_zero_trust_access_group_include_ip.dart';
import 'get_zero_trust_access_group_include_ip_list.dart';
import 'get_zero_trust_access_group_include_linked_app_token.dart';
import 'get_zero_trust_access_group_include_login_method.dart';
import 'get_zero_trust_access_group_include_oidc.dart';
import 'get_zero_trust_access_group_include_okta.dart';
import 'get_zero_trust_access_group_include_saml.dart';
import 'get_zero_trust_access_group_include_service_token.dart';
import 'get_zero_trust_access_group_include_service_token_tag.dart';
import 'get_zero_trust_access_group_include_user_risk_score.dart';

class const GetZeroTrustAccessGroupInclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeAuthContext>
  authContext,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeAzureAd> azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessGroupIncludeCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeCommonName>
  commonName,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeDevicePosture>
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeEmail> email,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeEmailDomain>
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeExternalEvaluation>
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeGeo> geo,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeGithubOrganization>
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeGroup> group,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeGsuite> gsuite,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeIp> ip,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeIpList> ipList,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeLinkedAppToken>
  linkedAppToken,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeLoginMethod>
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeSaml> saml,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeServiceToken>
  serviceToken,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeServiceTokenTag>
  serviceTokenTag,
  required final pulumi.Input<GetZeroTrustAccessGroupIncludeUserRiskScore>
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIncludeUserRiskScore,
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
        GetZeroTrustAccessGroupIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessGroupIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessGroupIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessGroupIncludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessGroupIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessGroupIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessGroupIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessGroupIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessGroupIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessGroupIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessGroupIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessGroupIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessGroupIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessGroupIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessGroupIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessGroupIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessGroupIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessGroupIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessGroupIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessGroupIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessGroupIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessGroupIncludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessGroupIncludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessGroupIncludeUserRiskScore.fromMap,
      ),
    );
  }
}
