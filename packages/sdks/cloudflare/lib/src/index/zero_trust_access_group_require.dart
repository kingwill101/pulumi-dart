// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_group_require_auth_context.dart';
import 'zero_trust_access_group_require_auth_method.dart';
import 'zero_trust_access_group_require_azure_ad.dart';
import 'zero_trust_access_group_require_cloudflare_account_member.dart';
import 'zero_trust_access_group_require_common_name.dart';
import 'zero_trust_access_group_require_device_posture.dart';
import 'zero_trust_access_group_require_email.dart';
import 'zero_trust_access_group_require_email_domain.dart';
import 'zero_trust_access_group_require_email_list.dart';
import 'zero_trust_access_group_require_external_evaluation.dart';
import 'zero_trust_access_group_require_geo.dart';
import 'zero_trust_access_group_require_github_organization.dart';
import 'zero_trust_access_group_require_group.dart';
import 'zero_trust_access_group_require_gsuite.dart';
import 'zero_trust_access_group_require_ip.dart';
import 'zero_trust_access_group_require_ip_list.dart';
import 'zero_trust_access_group_require_linked_app_token.dart';
import 'zero_trust_access_group_require_login_method.dart';
import 'zero_trust_access_group_require_oidc.dart';
import 'zero_trust_access_group_require_okta.dart';
import 'zero_trust_access_group_require_saml.dart';
import 'zero_trust_access_group_require_service_token.dart';
import 'zero_trust_access_group_require_service_token_tag.dart';
import 'zero_trust_access_group_require_user_risk_score.dart';

class const ZeroTrustAccessGroupRequire({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<ZeroTrustAccessGroupRequireAuthContext?>? authContext,
  final pulumi.Input<ZeroTrustAccessGroupRequireAuthMethod?>? authMethod,
  final pulumi.Input<ZeroTrustAccessGroupRequireAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<ZeroTrustAccessGroupRequireCloudflareAccountMember?>?
  cloudflareAccountMember,
  final pulumi.Input<ZeroTrustAccessGroupRequireCommonName?>? commonName,
  final pulumi.Input<ZeroTrustAccessGroupRequireDevicePosture?>? devicePosture,
  final pulumi.Input<ZeroTrustAccessGroupRequireEmail?>? email,
  final pulumi.Input<ZeroTrustAccessGroupRequireEmailDomain?>? emailDomain,
  final pulumi.Input<ZeroTrustAccessGroupRequireEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<ZeroTrustAccessGroupRequireExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<ZeroTrustAccessGroupRequireGeo?>? geo,
  final pulumi.Input<ZeroTrustAccessGroupRequireGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<ZeroTrustAccessGroupRequireGroup?>? group,
  final pulumi.Input<ZeroTrustAccessGroupRequireGsuite?>? gsuite,
  final pulumi.Input<ZeroTrustAccessGroupRequireIp?>? ip,
  final pulumi.Input<ZeroTrustAccessGroupRequireIpList?>? ipList,
  final pulumi.Input<ZeroTrustAccessGroupRequireLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<ZeroTrustAccessGroupRequireLoginMethod?>? loginMethod,
  final pulumi.Input<ZeroTrustAccessGroupRequireOidc?>? oidc,
  final pulumi.Input<ZeroTrustAccessGroupRequireOkta?>? okta,
  final pulumi.Input<ZeroTrustAccessGroupRequireSaml?>? saml,
  final pulumi.Input<ZeroTrustAccessGroupRequireServiceToken?>? serviceToken,
  final pulumi.Input<ZeroTrustAccessGroupRequireServiceTokenTag?>?
  serviceTokenTag,
  final pulumi.Input<ZeroTrustAccessGroupRequireUserRiskScore?>? userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'cloudflareAccountMember':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessGroupRequireUserRiskScore,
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
        ZeroTrustAccessGroupRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        ZeroTrustAccessGroupRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        ZeroTrustAccessGroupRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeOptionalObjectInput(
        map['cloudflareAccountMember'],
        ZeroTrustAccessGroupRequireCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        ZeroTrustAccessGroupRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        ZeroTrustAccessGroupRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        ZeroTrustAccessGroupRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        ZeroTrustAccessGroupRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        ZeroTrustAccessGroupRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        ZeroTrustAccessGroupRequireExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        ZeroTrustAccessGroupRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        ZeroTrustAccessGroupRequireGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        ZeroTrustAccessGroupRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        ZeroTrustAccessGroupRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        ZeroTrustAccessGroupRequireIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        ZeroTrustAccessGroupRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        ZeroTrustAccessGroupRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        ZeroTrustAccessGroupRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        ZeroTrustAccessGroupRequireOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        ZeroTrustAccessGroupRequireOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        ZeroTrustAccessGroupRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        ZeroTrustAccessGroupRequireServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeOptionalObjectInput(
        map['serviceTokenTag'],
        ZeroTrustAccessGroupRequireServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeOptionalObjectInput(
        map['userRiskScore'],
        ZeroTrustAccessGroupRequireUserRiskScore.fromMap,
      ),
    );
  }
}
