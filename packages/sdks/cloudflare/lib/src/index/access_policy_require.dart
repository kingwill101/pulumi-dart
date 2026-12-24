// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_policy_require_auth_context.dart';
import 'access_policy_require_auth_method.dart';
import 'access_policy_require_azure_ad.dart';
import 'access_policy_require_cloudflare_account_member.dart';
import 'access_policy_require_common_name.dart';
import 'access_policy_require_device_posture.dart';
import 'access_policy_require_email.dart';
import 'access_policy_require_email_domain.dart';
import 'access_policy_require_email_list.dart';
import 'access_policy_require_external_evaluation.dart';
import 'access_policy_require_geo.dart';
import 'access_policy_require_github_organization.dart';
import 'access_policy_require_group.dart';
import 'access_policy_require_gsuite.dart';
import 'access_policy_require_ip.dart';
import 'access_policy_require_ip_list.dart';
import 'access_policy_require_linked_app_token.dart';
import 'access_policy_require_login_method.dart';
import 'access_policy_require_oidc.dart';
import 'access_policy_require_okta.dart';
import 'access_policy_require_saml.dart';
import 'access_policy_require_service_token.dart';
import 'access_policy_require_service_token_tag.dart';
import 'access_policy_require_user_risk_score.dart';

class const AccessPolicyRequire({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<AccessPolicyRequireAuthContext?>? authContext,
  final pulumi.Input<AccessPolicyRequireAuthMethod?>? authMethod,
  final pulumi.Input<AccessPolicyRequireAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<AccessPolicyRequireCloudflareAccountMember?>?
  cloudflareAccountMember,
  final pulumi.Input<AccessPolicyRequireCommonName?>? commonName,
  final pulumi.Input<AccessPolicyRequireDevicePosture?>? devicePosture,
  final pulumi.Input<AccessPolicyRequireEmail?>? email,
  final pulumi.Input<AccessPolicyRequireEmailDomain?>? emailDomain,
  final pulumi.Input<AccessPolicyRequireEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<AccessPolicyRequireExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<AccessPolicyRequireGeo?>? geo,
  final pulumi.Input<AccessPolicyRequireGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<AccessPolicyRequireGroup?>? group,
  final pulumi.Input<AccessPolicyRequireGsuite?>? gsuite,
  final pulumi.Input<AccessPolicyRequireIp?>? ip,
  final pulumi.Input<AccessPolicyRequireIpList?>? ipList,
  final pulumi.Input<AccessPolicyRequireLinkedAppToken?>? linkedAppToken,
  final pulumi.Input<AccessPolicyRequireLoginMethod?>? loginMethod,
  final pulumi.Input<AccessPolicyRequireOidc?>? oidc,
  final pulumi.Input<AccessPolicyRequireOkta?>? okta,
  final pulumi.Input<AccessPolicyRequireSaml?>? saml,
  final pulumi.Input<AccessPolicyRequireServiceToken?>? serviceToken,
  final pulumi.Input<AccessPolicyRequireServiceTokenTag?>? serviceTokenTag,
  final pulumi.Input<AccessPolicyRequireUserRiskScore?>? userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'cloudflareAccountMember':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyRequireUserRiskScore,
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
        AccessPolicyRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        AccessPolicyRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        AccessPolicyRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeOptionalObjectInput(
        map['cloudflareAccountMember'],
        AccessPolicyRequireCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        AccessPolicyRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        AccessPolicyRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        AccessPolicyRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        AccessPolicyRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        AccessPolicyRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        AccessPolicyRequireExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        AccessPolicyRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        AccessPolicyRequireGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        AccessPolicyRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        AccessPolicyRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        AccessPolicyRequireIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        AccessPolicyRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        AccessPolicyRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        AccessPolicyRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        AccessPolicyRequireOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        AccessPolicyRequireOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        AccessPolicyRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        AccessPolicyRequireServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeOptionalObjectInput(
        map['serviceTokenTag'],
        AccessPolicyRequireServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeOptionalObjectInput(
        map['userRiskScore'],
        AccessPolicyRequireUserRiskScore.fromMap,
      ),
    );
  }
}
