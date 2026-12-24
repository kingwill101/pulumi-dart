// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_group_exclude_auth_context.dart';
import 'zero_trust_access_group_exclude_auth_method.dart';
import 'zero_trust_access_group_exclude_azure_ad.dart';
import 'zero_trust_access_group_exclude_cloudflare_account_member.dart';
import 'zero_trust_access_group_exclude_common_name.dart';
import 'zero_trust_access_group_exclude_device_posture.dart';
import 'zero_trust_access_group_exclude_email.dart';
import 'zero_trust_access_group_exclude_email_domain.dart';
import 'zero_trust_access_group_exclude_email_list.dart';
import 'zero_trust_access_group_exclude_external_evaluation.dart';
import 'zero_trust_access_group_exclude_geo.dart';
import 'zero_trust_access_group_exclude_github_organization.dart';
import 'zero_trust_access_group_exclude_group.dart';
import 'zero_trust_access_group_exclude_gsuite.dart';
import 'zero_trust_access_group_exclude_ip.dart';
import 'zero_trust_access_group_exclude_ip_list.dart';
import 'zero_trust_access_group_exclude_linked_app_token.dart';
import 'zero_trust_access_group_exclude_login_method.dart';
import 'zero_trust_access_group_exclude_oidc.dart';
import 'zero_trust_access_group_exclude_okta.dart';
import 'zero_trust_access_group_exclude_saml.dart';
import 'zero_trust_access_group_exclude_service_token.dart';
import 'zero_trust_access_group_exclude_service_token_tag.dart';
import 'zero_trust_access_group_exclude_user_risk_score.dart';

class const ZeroTrustAccessGroupExclude({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<ZeroTrustAccessGroupExcludeAuthContext?>? authContext,
  final pulumi.Input<ZeroTrustAccessGroupExcludeAuthMethod?>? authMethod,
  final pulumi.Input<ZeroTrustAccessGroupExcludeAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<ZeroTrustAccessGroupExcludeCloudflareAccountMember?>?
  cloudflareAccountMember,
  final pulumi.Input<ZeroTrustAccessGroupExcludeCommonName?>? commonName,
  final pulumi.Input<ZeroTrustAccessGroupExcludeDevicePosture?>? devicePosture,
  final pulumi.Input<ZeroTrustAccessGroupExcludeEmail?>? email,
  final pulumi.Input<ZeroTrustAccessGroupExcludeEmailDomain?>? emailDomain,
  final pulumi.Input<ZeroTrustAccessGroupExcludeEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<ZeroTrustAccessGroupExcludeExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<ZeroTrustAccessGroupExcludeGeo?>? geo,
  final pulumi.Input<ZeroTrustAccessGroupExcludeGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<ZeroTrustAccessGroupExcludeGroup?>? group,
  final pulumi.Input<ZeroTrustAccessGroupExcludeGsuite?>? gsuite,
  final pulumi.Input<ZeroTrustAccessGroupExcludeIp?>? ip,
  final pulumi.Input<ZeroTrustAccessGroupExcludeIpList?>? ipList,
  final pulumi.Input<ZeroTrustAccessGroupExcludeLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<ZeroTrustAccessGroupExcludeLoginMethod?>? loginMethod,
  final pulumi.Input<ZeroTrustAccessGroupExcludeOidc?>? oidc,
  final pulumi.Input<ZeroTrustAccessGroupExcludeOkta?>? okta,
  final pulumi.Input<ZeroTrustAccessGroupExcludeSaml?>? saml,
  final pulumi.Input<ZeroTrustAccessGroupExcludeServiceToken?>? serviceToken,
  final pulumi.Input<ZeroTrustAccessGroupExcludeServiceTokenTag?>?
  serviceTokenTag,
  final pulumi.Input<ZeroTrustAccessGroupExcludeUserRiskScore?>? userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'cloudflareAccountMember':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupExcludeUserRiskScore,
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
        ZeroTrustAccessGroupExcludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        ZeroTrustAccessGroupExcludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        ZeroTrustAccessGroupExcludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeOptionalObjectInput(
        map['cloudflareAccountMember'],
        ZeroTrustAccessGroupExcludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        ZeroTrustAccessGroupExcludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        ZeroTrustAccessGroupExcludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        ZeroTrustAccessGroupExcludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        ZeroTrustAccessGroupExcludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        ZeroTrustAccessGroupExcludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        ZeroTrustAccessGroupExcludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        ZeroTrustAccessGroupExcludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        ZeroTrustAccessGroupExcludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        ZeroTrustAccessGroupExcludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        ZeroTrustAccessGroupExcludeGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        ZeroTrustAccessGroupExcludeIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        ZeroTrustAccessGroupExcludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        ZeroTrustAccessGroupExcludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        ZeroTrustAccessGroupExcludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        ZeroTrustAccessGroupExcludeOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        ZeroTrustAccessGroupExcludeOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        ZeroTrustAccessGroupExcludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        ZeroTrustAccessGroupExcludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeOptionalObjectInput(
        map['serviceTokenTag'],
        ZeroTrustAccessGroupExcludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeOptionalObjectInput(
        map['userRiskScore'],
        ZeroTrustAccessGroupExcludeUserRiskScore.fromMap,
      ),
    );
  }
}
