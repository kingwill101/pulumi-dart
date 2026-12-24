// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_groups_result_is_default_auth_context.dart';
import 'get_zero_trust_access_groups_result_is_default_auth_method.dart';
import 'get_zero_trust_access_groups_result_is_default_azure_ad.dart';
import 'get_zero_trust_access_groups_result_is_default_cloudflare_account_member.dart';
import 'get_zero_trust_access_groups_result_is_default_common_name.dart';
import 'get_zero_trust_access_groups_result_is_default_device_posture.dart';
import 'get_zero_trust_access_groups_result_is_default_email.dart';
import 'get_zero_trust_access_groups_result_is_default_email_domain.dart';
import 'get_zero_trust_access_groups_result_is_default_email_list.dart';
import 'get_zero_trust_access_groups_result_is_default_external_evaluation.dart';
import 'get_zero_trust_access_groups_result_is_default_geo.dart';
import 'get_zero_trust_access_groups_result_is_default_github_organization.dart';
import 'get_zero_trust_access_groups_result_is_default_group.dart';
import 'get_zero_trust_access_groups_result_is_default_gsuite.dart';
import 'get_zero_trust_access_groups_result_is_default_ip.dart';
import 'get_zero_trust_access_groups_result_is_default_ip_list.dart';
import 'get_zero_trust_access_groups_result_is_default_linked_app_token.dart';
import 'get_zero_trust_access_groups_result_is_default_login_method.dart';
import 'get_zero_trust_access_groups_result_is_default_oidc.dart';
import 'get_zero_trust_access_groups_result_is_default_okta.dart';
import 'get_zero_trust_access_groups_result_is_default_saml.dart';
import 'get_zero_trust_access_groups_result_is_default_service_token.dart';
import 'get_zero_trust_access_groups_result_is_default_service_token_tag.dart';
import 'get_zero_trust_access_groups_result_is_default_user_risk_score.dart';

class const GetZeroTrustAccessGroupsResultIsDefault({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultAuthContext
  >
  authContext,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultAzureAd>
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultCommonName>
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultDevicePosture
  >
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultEmail>
  email,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultEmailDomain
  >
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultGeo> geo,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultGroup>
  group,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultGsuite>
  gsuite,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultIp> ip,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultIpList>
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultLoginMethod
  >
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessGroupsResultIsDefaultSaml> saml,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultServiceToken
  >
  serviceToken,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultServiceTokenTag
  >
  serviceTokenTag,
  required final pulumi.Input<
    GetZeroTrustAccessGroupsResultIsDefaultUserRiskScore
  >
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupsResultIsDefaultUserRiskScore,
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
        GetZeroTrustAccessGroupsResultIsDefaultAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessGroupsResultIsDefaultAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessGroupsResultIsDefaultAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessGroupsResultIsDefaultCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessGroupsResultIsDefaultCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessGroupsResultIsDefaultDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessGroupsResultIsDefaultEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessGroupsResultIsDefaultEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessGroupsResultIsDefaultEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessGroupsResultIsDefaultExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessGroupsResultIsDefaultGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessGroupsResultIsDefaultGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessGroupsResultIsDefaultGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessGroupsResultIsDefaultGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessGroupsResultIsDefaultIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessGroupsResultIsDefaultIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessGroupsResultIsDefaultLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessGroupsResultIsDefaultLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessGroupsResultIsDefaultOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessGroupsResultIsDefaultOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessGroupsResultIsDefaultSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessGroupsResultIsDefaultServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessGroupsResultIsDefaultServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessGroupsResultIsDefaultUserRiskScore.fromMap,
      ),
    );
  }
}
