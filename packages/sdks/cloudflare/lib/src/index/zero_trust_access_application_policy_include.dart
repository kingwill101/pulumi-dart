// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_policy_include_auth_context.dart';
import 'zero_trust_access_application_policy_include_auth_method.dart';
import 'zero_trust_access_application_policy_include_azure_ad.dart';
import 'zero_trust_access_application_policy_include_common_name.dart';
import 'zero_trust_access_application_policy_include_device_posture.dart';
import 'zero_trust_access_application_policy_include_email.dart';
import 'zero_trust_access_application_policy_include_email_domain.dart';
import 'zero_trust_access_application_policy_include_email_list.dart';
import 'zero_trust_access_application_policy_include_external_evaluation.dart';
import 'zero_trust_access_application_policy_include_geo.dart';
import 'zero_trust_access_application_policy_include_github_organization.dart';
import 'zero_trust_access_application_policy_include_group.dart';
import 'zero_trust_access_application_policy_include_gsuite.dart';
import 'zero_trust_access_application_policy_include_ip.dart';
import 'zero_trust_access_application_policy_include_ip_list.dart';
import 'zero_trust_access_application_policy_include_linked_app_token.dart';
import 'zero_trust_access_application_policy_include_login_method.dart';
import 'zero_trust_access_application_policy_include_oidc.dart';
import 'zero_trust_access_application_policy_include_okta.dart';
import 'zero_trust_access_application_policy_include_saml.dart';
import 'zero_trust_access_application_policy_include_service_token.dart';

class const ZeroTrustAccessApplicationPolicyInclude({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeAuthContext?>?
  authContext,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeAuthMethod?>?
  authMethod,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeCommonName?>?
  commonName,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeDevicePosture?>?
  devicePosture,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeEmail?>? email,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeEmailDomain?>?
  emailDomain,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeEmailList?>?
  emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<
    ZeroTrustAccessApplicationPolicyIncludeExternalEvaluation?
  >?
  externalEvaluation,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeGeo?>? geo,
  final pulumi.Input<
    ZeroTrustAccessApplicationPolicyIncludeGithubOrganization?
  >?
  githubOrganization,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeGroup?>? group,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeGsuite?>? gsuite,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeIp?>? ip,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeIpList?>? ipList,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeLoginMethod?>?
  loginMethod,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeOidc?>? oidc,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeOkta?>? okta,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeSaml?>? saml,
  final pulumi.Input<ZeroTrustAccessApplicationPolicyIncludeServiceToken?>?
  serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyIncludeServiceToken,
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
        ZeroTrustAccessApplicationPolicyIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        ZeroTrustAccessApplicationPolicyIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        ZeroTrustAccessApplicationPolicyIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        ZeroTrustAccessApplicationPolicyIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        ZeroTrustAccessApplicationPolicyIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        ZeroTrustAccessApplicationPolicyIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        ZeroTrustAccessApplicationPolicyIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        ZeroTrustAccessApplicationPolicyIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        ZeroTrustAccessApplicationPolicyIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        ZeroTrustAccessApplicationPolicyIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        ZeroTrustAccessApplicationPolicyIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        ZeroTrustAccessApplicationPolicyIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        ZeroTrustAccessApplicationPolicyIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        ZeroTrustAccessApplicationPolicyIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        ZeroTrustAccessApplicationPolicyIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        ZeroTrustAccessApplicationPolicyIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        ZeroTrustAccessApplicationPolicyIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        ZeroTrustAccessApplicationPolicyIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        ZeroTrustAccessApplicationPolicyIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        ZeroTrustAccessApplicationPolicyIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        ZeroTrustAccessApplicationPolicyIncludeServiceToken.fromMap,
      ),
    );
  }
}
