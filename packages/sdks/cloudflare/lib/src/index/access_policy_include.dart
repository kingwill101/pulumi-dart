// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_policy_include_auth_context.dart';
import 'access_policy_include_auth_method.dart';
import 'access_policy_include_azure_ad.dart';
import 'access_policy_include_cloudflare_account_member.dart';
import 'access_policy_include_common_name.dart';
import 'access_policy_include_device_posture.dart';
import 'access_policy_include_email.dart';
import 'access_policy_include_email_domain.dart';
import 'access_policy_include_email_list.dart';
import 'access_policy_include_external_evaluation.dart';
import 'access_policy_include_geo.dart';
import 'access_policy_include_github_organization.dart';
import 'access_policy_include_group.dart';
import 'access_policy_include_gsuite.dart';
import 'access_policy_include_ip.dart';
import 'access_policy_include_ip_list.dart';
import 'access_policy_include_linked_app_token.dart';
import 'access_policy_include_login_method.dart';
import 'access_policy_include_oidc.dart';
import 'access_policy_include_okta.dart';
import 'access_policy_include_saml.dart';
import 'access_policy_include_service_token.dart';
import 'access_policy_include_service_token_tag.dart';
import 'access_policy_include_user_risk_score.dart';

class const AccessPolicyInclude({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<AccessPolicyIncludeAuthContext?>? authContext,
  final pulumi.Input<AccessPolicyIncludeAuthMethod?>? authMethod,
  final pulumi.Input<AccessPolicyIncludeAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<AccessPolicyIncludeCloudflareAccountMember?>?
  cloudflareAccountMember,
  final pulumi.Input<AccessPolicyIncludeCommonName?>? commonName,
  final pulumi.Input<AccessPolicyIncludeDevicePosture?>? devicePosture,
  final pulumi.Input<AccessPolicyIncludeEmail?>? email,
  final pulumi.Input<AccessPolicyIncludeEmailDomain?>? emailDomain,
  final pulumi.Input<AccessPolicyIncludeEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<AccessPolicyIncludeExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<AccessPolicyIncludeGeo?>? geo,
  final pulumi.Input<AccessPolicyIncludeGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<AccessPolicyIncludeGroup?>? group,
  final pulumi.Input<AccessPolicyIncludeGsuite?>? gsuite,
  final pulumi.Input<AccessPolicyIncludeIp?>? ip,
  final pulumi.Input<AccessPolicyIncludeIpList?>? ipList,
  final pulumi.Input<AccessPolicyIncludeLinkedAppToken?>? linkedAppToken,
  final pulumi.Input<AccessPolicyIncludeLoginMethod?>? loginMethod,
  final pulumi.Input<AccessPolicyIncludeOidc?>? oidc,
  final pulumi.Input<AccessPolicyIncludeOkta?>? okta,
  final pulumi.Input<AccessPolicyIncludeSaml?>? saml,
  final pulumi.Input<AccessPolicyIncludeServiceToken?>? serviceToken,
  final pulumi.Input<AccessPolicyIncludeServiceTokenTag?>? serviceTokenTag,
  final pulumi.Input<AccessPolicyIncludeUserRiskScore?>? userRiskScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'cloudflareAccountMember':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeCloudflareAccountMember,
            Map<String, dynamic>
          >(cloudflareAccountMember, (value) => value.toMap()),
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
      'serviceTokenTag':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeServiceTokenTag,
            Map<String, dynamic>
          >(serviceTokenTag, (value) => value.toMap()),
      'userRiskScore':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyIncludeUserRiskScore,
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
        AccessPolicyIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        AccessPolicyIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        AccessPolicyIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudflareAccountMember: pulumi.decodeOptionalObjectInput(
        map['cloudflareAccountMember'],
        AccessPolicyIncludeCloudflareAccountMember.fromMap,
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        AccessPolicyIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        AccessPolicyIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        AccessPolicyIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        AccessPolicyIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        AccessPolicyIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        AccessPolicyIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        AccessPolicyIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        AccessPolicyIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        AccessPolicyIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        AccessPolicyIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        AccessPolicyIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        AccessPolicyIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        AccessPolicyIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        AccessPolicyIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        AccessPolicyIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        AccessPolicyIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        AccessPolicyIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        AccessPolicyIncludeServiceToken.fromMap,
      ),
      serviceTokenTag: pulumi.decodeOptionalObjectInput(
        map['serviceTokenTag'],
        AccessPolicyIncludeServiceTokenTag.fromMap,
      ),
      userRiskScore: pulumi.decodeOptionalObjectInput(
        map['userRiskScore'],
        AccessPolicyIncludeUserRiskScore.fromMap,
      ),
    );
  }
}
