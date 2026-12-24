// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_group_include_auth_context.dart';
import 'zero_trust_access_group_include_auth_method.dart';
import 'zero_trust_access_group_include_azure_ad.dart';
import 'zero_trust_access_group_include_cloudflare_account_member.dart';
import 'zero_trust_access_group_include_common_name.dart';
import 'zero_trust_access_group_include_device_posture.dart';
import 'zero_trust_access_group_include_email.dart';
import 'zero_trust_access_group_include_email_domain.dart';
import 'zero_trust_access_group_include_email_list.dart';
import 'zero_trust_access_group_include_external_evaluation.dart';
import 'zero_trust_access_group_include_geo.dart';
import 'zero_trust_access_group_include_github_organization.dart';
import 'zero_trust_access_group_include_group.dart';
import 'zero_trust_access_group_include_gsuite.dart';
import 'zero_trust_access_group_include_ip.dart';
import 'zero_trust_access_group_include_ip_list.dart';
import 'zero_trust_access_group_include_linked_app_token.dart';
import 'zero_trust_access_group_include_login_method.dart';
import 'zero_trust_access_group_include_oidc.dart';
import 'zero_trust_access_group_include_okta.dart';
import 'zero_trust_access_group_include_saml.dart';
import 'zero_trust_access_group_include_service_token.dart';
import 'zero_trust_access_group_include_service_token_tag.dart';
import 'zero_trust_access_group_include_user_risk_score.dart';

class const ZeroTrustAccessGroupInclude({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<ZeroTrustAccessGroupIncludeAuthContext?>? authContext,
  final pulumi.Input<ZeroTrustAccessGroupIncludeAuthMethod?>? authMethod,
  final pulumi.Input<ZeroTrustAccessGroupIncludeAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<ZeroTrustAccessGroupIncludeCloudflareAccountMember?>?
  cloudflareAccountMember,
  final pulumi.Input<ZeroTrustAccessGroupIncludeCommonName?>? commonName,
  final pulumi.Input<ZeroTrustAccessGroupIncludeDevicePosture?>? devicePosture,
  final pulumi.Input<ZeroTrustAccessGroupIncludeEmail?>? email,
  final pulumi.Input<ZeroTrustAccessGroupIncludeEmailDomain?>? emailDomain,
  final pulumi.Input<ZeroTrustAccessGroupIncludeEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<ZeroTrustAccessGroupIncludeExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<ZeroTrustAccessGroupIncludeGeo?>? geo,
  final pulumi.Input<ZeroTrustAccessGroupIncludeGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<ZeroTrustAccessGroupIncludeGroup?>? group,
  final pulumi.Input<ZeroTrustAccessGroupIncludeGsuite?>? gsuite,
  final pulumi.Input<ZeroTrustAccessGroupIncludeIp?>? ip,
  final pulumi.Input<ZeroTrustAccessGroupIncludeIpList?>? ipList,
  final pulumi.Input<ZeroTrustAccessGroupIncludeLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<ZeroTrustAccessGroupIncludeLoginMethod?>? loginMethod,
  final pulumi.Input<ZeroTrustAccessGroupIncludeOidc?>? oidc,
  final pulumi.Input<ZeroTrustAccessGroupIncludeOkta?>? okta,
  final pulumi.Input<ZeroTrustAccessGroupIncludeSaml?>? saml,
  final pulumi.Input<ZeroTrustAccessGroupIncludeServiceToken?>? serviceToken,
  final pulumi.Input<ZeroTrustAccessGroupIncludeServiceTokenTag?>?
  serviceTokenTag,
  final pulumi.Input<ZeroTrustAccessGroupIncludeUserRiskScore?>? userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'cloudflareAccountMember':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupIncludeUserRiskScore,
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
        ZeroTrustAccessGroupIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        ZeroTrustAccessGroupIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        ZeroTrustAccessGroupIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeOptionalObjectInput(
        map['cloudflareAccountMember'],
        ZeroTrustAccessGroupIncludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        ZeroTrustAccessGroupIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        ZeroTrustAccessGroupIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        ZeroTrustAccessGroupIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        ZeroTrustAccessGroupIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        ZeroTrustAccessGroupIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        ZeroTrustAccessGroupIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        ZeroTrustAccessGroupIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        ZeroTrustAccessGroupIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        ZeroTrustAccessGroupIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        ZeroTrustAccessGroupIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        ZeroTrustAccessGroupIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        ZeroTrustAccessGroupIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        ZeroTrustAccessGroupIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        ZeroTrustAccessGroupIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        ZeroTrustAccessGroupIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        ZeroTrustAccessGroupIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        ZeroTrustAccessGroupIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        ZeroTrustAccessGroupIncludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeOptionalObjectInput(
        map['serviceTokenTag'],
        ZeroTrustAccessGroupIncludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeOptionalObjectInput(
        map['userRiskScore'],
        ZeroTrustAccessGroupIncludeUserRiskScore.fromMap,
      ),
    );
  }
}
