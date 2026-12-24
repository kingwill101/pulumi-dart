// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_group_is_default_auth_context.dart';
import 'get_zero_trust_access_group_is_default_auth_method.dart';
import 'get_zero_trust_access_group_is_default_azure_ad.dart';
import 'get_zero_trust_access_group_is_default_cloudflare_account_member.dart';
import 'get_zero_trust_access_group_is_default_common_name.dart';
import 'get_zero_trust_access_group_is_default_device_posture.dart';
import 'get_zero_trust_access_group_is_default_email.dart';
import 'get_zero_trust_access_group_is_default_email_domain.dart';
import 'get_zero_trust_access_group_is_default_email_list.dart';
import 'get_zero_trust_access_group_is_default_external_evaluation.dart';
import 'get_zero_trust_access_group_is_default_geo.dart';
import 'get_zero_trust_access_group_is_default_github_organization.dart';
import 'get_zero_trust_access_group_is_default_group.dart';
import 'get_zero_trust_access_group_is_default_gsuite.dart';
import 'get_zero_trust_access_group_is_default_ip.dart';
import 'get_zero_trust_access_group_is_default_ip_list.dart';
import 'get_zero_trust_access_group_is_default_linked_app_token.dart';
import 'get_zero_trust_access_group_is_default_login_method.dart';
import 'get_zero_trust_access_group_is_default_oidc.dart';
import 'get_zero_trust_access_group_is_default_okta.dart';
import 'get_zero_trust_access_group_is_default_saml.dart';
import 'get_zero_trust_access_group_is_default_service_token.dart';
import 'get_zero_trust_access_group_is_default_service_token_tag.dart';
import 'get_zero_trust_access_group_is_default_user_risk_score.dart';

class const GetZeroTrustAccessGroupIsDefault({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultAuthContext>
  authContext,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultAzureAd> azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessGroupIsDefaultCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultCommonName>
  commonName,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultDevicePosture>
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultEmail> email,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultEmailDomain>
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessGroupIsDefaultExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultGeo> geo,
  required final pulumi.Input<
    GetZeroTrustAccessGroupIsDefaultGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultGroup> group,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultGsuite> gsuite,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultIp> ip,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultIpList> ipList,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultLinkedAppToken>
  linkedAppToken,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultLoginMethod>
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultSaml> saml,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultServiceToken>
  serviceToken,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultServiceTokenTag>
  serviceTokenTag,
  required final pulumi.Input<GetZeroTrustAccessGroupIsDefaultUserRiskScore>
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupIsDefaultUserRiskScore,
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
        GetZeroTrustAccessGroupIsDefaultAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessGroupIsDefaultAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessGroupIsDefaultAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessGroupIsDefaultCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessGroupIsDefaultCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessGroupIsDefaultDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessGroupIsDefaultEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessGroupIsDefaultEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessGroupIsDefaultEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessGroupIsDefaultExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessGroupIsDefaultGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessGroupIsDefaultGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessGroupIsDefaultGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessGroupIsDefaultGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessGroupIsDefaultIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessGroupIsDefaultIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessGroupIsDefaultLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessGroupIsDefaultLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessGroupIsDefaultOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessGroupIsDefaultOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessGroupIsDefaultSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessGroupIsDefaultServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessGroupIsDefaultServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessGroupIsDefaultUserRiskScore.fromMap,
      ),
    );
  }
}
