// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_policy_exclude_auth_context.dart';
import 'zero_trust_access_application_policy_exclude_auth_method.dart';
import 'zero_trust_access_application_policy_exclude_azure_ad.dart';
import 'zero_trust_access_application_policy_exclude_common_name.dart';
import 'zero_trust_access_application_policy_exclude_device_posture.dart';
import 'zero_trust_access_application_policy_exclude_email.dart';
import 'zero_trust_access_application_policy_exclude_email_domain.dart';
import 'zero_trust_access_application_policy_exclude_email_list.dart';
import 'zero_trust_access_application_policy_exclude_external_evaluation.dart';
import 'zero_trust_access_application_policy_exclude_geo.dart';
import 'zero_trust_access_application_policy_exclude_github_organization.dart';
import 'zero_trust_access_application_policy_exclude_group.dart';
import 'zero_trust_access_application_policy_exclude_gsuite.dart';
import 'zero_trust_access_application_policy_exclude_ip.dart';
import 'zero_trust_access_application_policy_exclude_ip_list.dart';
import 'zero_trust_access_application_policy_exclude_linked_app_token.dart';
import 'zero_trust_access_application_policy_exclude_login_method.dart';
import 'zero_trust_access_application_policy_exclude_oidc.dart';
import 'zero_trust_access_application_policy_exclude_okta.dart';
import 'zero_trust_access_application_policy_exclude_saml.dart';
import 'zero_trust_access_application_policy_exclude_service_token.dart';

class const ZeroTrustAccessApplicationPolicyExclude({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeAuthContext?>?
  authContext,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeAuthMethod?>?
  authMethod,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeCommonName?>?
  commonName,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeDevicePosture?>?
  devicePosture,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeEmail?>? email,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeEmailDomain?>?
  emailDomain,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeEmailList?>?
  emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<
    ZeroTrustAccessApplicationPolicyExcludeExternalEvaluation?
  >?
  externalEvaluation,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeGeo?>? geo,
  final pulumi.Input<
    ZeroTrustAccessApplicationPolicyExcludeGithubOrganization?
  >?
  githubOrganization,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeGroup?>? group,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeGsuite?>? gsuite,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeIp?>? ip,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeIpList?>? ipList,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeLoginMethod?>?
  loginMethod,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeOidc?>? oidc,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeOkta?>? okta,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeSaml?>? saml,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyExcludeServiceToken?>?
  serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyExcludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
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
        ZeroTrustAccessApplicationPolicyExcludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        ZeroTrustAccessApplicationPolicyExcludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        ZeroTrustAccessApplicationPolicyExcludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        ZeroTrustAccessApplicationPolicyExcludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        ZeroTrustAccessApplicationPolicyExcludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        ZeroTrustAccessApplicationPolicyExcludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        ZeroTrustAccessApplicationPolicyExcludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        ZeroTrustAccessApplicationPolicyExcludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        ZeroTrustAccessApplicationPolicyExcludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        ZeroTrustAccessApplicationPolicyExcludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        ZeroTrustAccessApplicationPolicyExcludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        ZeroTrustAccessApplicationPolicyExcludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        ZeroTrustAccessApplicationPolicyExcludeGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        ZeroTrustAccessApplicationPolicyExcludeIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        ZeroTrustAccessApplicationPolicyExcludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        ZeroTrustAccessApplicationPolicyExcludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        ZeroTrustAccessApplicationPolicyExcludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        ZeroTrustAccessApplicationPolicyExcludeOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        ZeroTrustAccessApplicationPolicyExcludeOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        ZeroTrustAccessApplicationPolicyExcludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        ZeroTrustAccessApplicationPolicyExcludeServiceToken.fromMap,
      ),
    );
  }
}
