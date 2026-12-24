// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_policy_include_auth_context.dart';
import 'zero_trust_access_policy_include_auth_method.dart';
import 'zero_trust_access_policy_include_azure_ad.dart';
import 'zero_trust_access_policy_include_cloudflare_account_member.dart';
import 'zero_trust_access_policy_include_common_name.dart';
import 'zero_trust_access_policy_include_device_posture.dart';
import 'zero_trust_access_policy_include_email.dart';
import 'zero_trust_access_policy_include_email_domain.dart';
import 'zero_trust_access_policy_include_email_list.dart';
import 'zero_trust_access_policy_include_external_evaluation.dart';
import 'zero_trust_access_policy_include_geo.dart';
import 'zero_trust_access_policy_include_github_organization.dart';
import 'zero_trust_access_policy_include_group.dart';
import 'zero_trust_access_policy_include_gsuite.dart';
import 'zero_trust_access_policy_include_ip.dart';
import 'zero_trust_access_policy_include_ip_list.dart';
import 'zero_trust_access_policy_include_linked_app_token.dart';
import 'zero_trust_access_policy_include_login_method.dart';
import 'zero_trust_access_policy_include_oidc.dart';
import 'zero_trust_access_policy_include_okta.dart';
import 'zero_trust_access_policy_include_saml.dart';
import 'zero_trust_access_policy_include_service_token.dart';
import 'zero_trust_access_policy_include_service_token_tag.dart';
import 'zero_trust_access_policy_include_user_risk_score.dart';

class const ZeroTrustAccessPolicyInclude({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeAuthContext?>? authContext,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeAuthMethod?>? authMethod,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeCloudflareAccountMember?>?
  cloudflareAccountMember,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeCommonName?>? commonName,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeDevicePosture?>? devicePosture,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeEmail?>? email,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeEmailDomain?>? emailDomain,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeGeo?>? geo,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeGroup?>? group,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeGsuite?>? gsuite,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeIp?>? ip,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeIpList?>? ipList,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeLoginMethod?>? loginMethod,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeOidc?>? oidc,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeOkta?>? okta,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeSaml?>? saml,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeServiceToken?>? serviceToken,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeServiceTokenTag?>?
  serviceTokenTag,
  final pulumi.Input<ZeroTrustAccessPolicyIncludeUserRiskScore?>? userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'cloudflareAccountMember':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessPolicyIncludeUserRiskScore,
            Map<String, dynamic>
          >(userRiskScore, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anyValidServiceToken: pulumi.decodeOptionalInput(
        map['anyValidServiceToken'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      authContext: pulumi.decodeOptionalObjectInput(
        map['authContext'],
        ZeroTrustAccessPolicyIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        ZeroTrustAccessPolicyIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        ZeroTrustAccessPolicyIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeOptionalObjectInput(
        map['cloudflareAccountMember'],
        ZeroTrustAccessPolicyIncludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        ZeroTrustAccessPolicyIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        ZeroTrustAccessPolicyIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        ZeroTrustAccessPolicyIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        ZeroTrustAccessPolicyIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        ZeroTrustAccessPolicyIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        ZeroTrustAccessPolicyIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        ZeroTrustAccessPolicyIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        ZeroTrustAccessPolicyIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        ZeroTrustAccessPolicyIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        ZeroTrustAccessPolicyIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        ZeroTrustAccessPolicyIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        ZeroTrustAccessPolicyIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        ZeroTrustAccessPolicyIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        ZeroTrustAccessPolicyIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        ZeroTrustAccessPolicyIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        ZeroTrustAccessPolicyIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        ZeroTrustAccessPolicyIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        ZeroTrustAccessPolicyIncludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeOptionalObjectInput(
        map['serviceTokenTag'],
        ZeroTrustAccessPolicyIncludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeOptionalObjectInput(
        map['userRiskScore'],
        ZeroTrustAccessPolicyIncludeUserRiskScore.fromMap,
      ),
    );
  }
}
