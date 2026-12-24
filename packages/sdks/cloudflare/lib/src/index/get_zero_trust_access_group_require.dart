// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_group_require_auth_context.dart';
import 'get_zero_trust_access_group_require_auth_method.dart';
import 'get_zero_trust_access_group_require_azure_ad.dart';
import 'get_zero_trust_access_group_require_cloudflare_account_member.dart';
import 'get_zero_trust_access_group_require_common_name.dart';
import 'get_zero_trust_access_group_require_device_posture.dart';
import 'get_zero_trust_access_group_require_email.dart';
import 'get_zero_trust_access_group_require_email_domain.dart';
import 'get_zero_trust_access_group_require_email_list.dart';
import 'get_zero_trust_access_group_require_external_evaluation.dart';
import 'get_zero_trust_access_group_require_geo.dart';
import 'get_zero_trust_access_group_require_github_organization.dart';
import 'get_zero_trust_access_group_require_group.dart';
import 'get_zero_trust_access_group_require_gsuite.dart';
import 'get_zero_trust_access_group_require_ip.dart';
import 'get_zero_trust_access_group_require_ip_list.dart';
import 'get_zero_trust_access_group_require_linked_app_token.dart';
import 'get_zero_trust_access_group_require_login_method.dart';
import 'get_zero_trust_access_group_require_oidc.dart';
import 'get_zero_trust_access_group_require_okta.dart';
import 'get_zero_trust_access_group_require_saml.dart';
import 'get_zero_trust_access_group_require_service_token.dart';
import 'get_zero_trust_access_group_require_service_token_tag.dart';
import 'get_zero_trust_access_group_require_user_risk_score.dart';

class const GetZeroTrustAccessGroupRequire({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireAuthContext>
  authContext,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireAuthMethod>
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireAzureAd> azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessGroupRequireCloudflareAccountMember
  >
  cloudflareAccountMember,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireCommonName>
  commonName,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireDevicePosture>
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireEmail> email,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireEmailDomain>
  emailDomain,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireEmailList>
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireExternalEvaluation>
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireGeo> geo,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireGithubOrganization>
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireGroup> group,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireGsuite> gsuite,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireIp> ip,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireIpList> ipList,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireLinkedAppToken>
  linkedAppToken,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireLoginMethod>
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireOidc> oidc,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireOkta> okta,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireSaml> saml,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireServiceToken>
  serviceToken,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireServiceTokenTag>
  serviceTokenTag,
  required final pulumi.Input<GetZeroTrustAccessGroupRequireUserRiskScore>
  userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'cloudflareAccountMember':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessGroupRequireUserRiskScore,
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
        GetZeroTrustAccessGroupRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessGroupRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessGroupRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeObjectInput(
        map['cloudflareAccountMember'],
        GetZeroTrustAccessGroupRequireCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessGroupRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessGroupRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessGroupRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessGroupRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessGroupRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessGroupRequireExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessGroupRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessGroupRequireGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessGroupRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessGroupRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessGroupRequireIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessGroupRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessGroupRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessGroupRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessGroupRequireOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessGroupRequireOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessGroupRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessGroupRequireServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeObjectInput(
        map['serviceTokenTag'],
        GetZeroTrustAccessGroupRequireServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeObjectInput(
        map['userRiskScore'],
        GetZeroTrustAccessGroupRequireUserRiskScore.fromMap,
      ),
    );
  }
}
