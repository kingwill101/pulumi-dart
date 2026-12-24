// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_application_policy_exclude_auth_context.dart';
import 'get_zero_trust_access_application_policy_exclude_auth_method.dart';
import 'get_zero_trust_access_application_policy_exclude_azure_ad.dart';
import 'get_zero_trust_access_application_policy_exclude_common_name.dart';
import 'get_zero_trust_access_application_policy_exclude_device_posture.dart';
import 'get_zero_trust_access_application_policy_exclude_email.dart';
import 'get_zero_trust_access_application_policy_exclude_email_domain.dart';
import 'get_zero_trust_access_application_policy_exclude_email_list.dart';
import 'get_zero_trust_access_application_policy_exclude_external_evaluation.dart';
import 'get_zero_trust_access_application_policy_exclude_geo.dart';
import 'get_zero_trust_access_application_policy_exclude_github_organization.dart';
import 'get_zero_trust_access_application_policy_exclude_group.dart';
import 'get_zero_trust_access_application_policy_exclude_gsuite.dart';
import 'get_zero_trust_access_application_policy_exclude_ip.dart';
import 'get_zero_trust_access_application_policy_exclude_ip_list.dart';
import 'get_zero_trust_access_application_policy_exclude_linked_app_token.dart';
import 'get_zero_trust_access_application_policy_exclude_login_method.dart';
import 'get_zero_trust_access_application_policy_exclude_oidc.dart';
import 'get_zero_trust_access_application_policy_exclude_okta.dart';
import 'get_zero_trust_access_application_policy_exclude_saml.dart';
import 'get_zero_trust_access_application_policy_exclude_service_token.dart';

class const GetZeroTrustAccessApplicationPolicyExclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeAuthContext
  >
  authContext,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeAuthMethod
  >
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeAzureAd>
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeCommonName
  >
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeDevicePosture
  >
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeEmail>
  email,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeEmailDomain
  >
  emailDomain,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeEmailList
  >
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeGeo>
  geo,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeGroup>
  group,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeGsuite>
  gsuite,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeIp> ip,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeIpList>
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeLoginMethod
  >
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeOidc>
  oidc,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeOkta>
  okta,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyExcludeSaml>
  saml,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyExcludeServiceToken
  >
  serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyExcludeServiceToken,
            Map<String, dynamic>
          >(serviceToken, (value) => value.toMap()),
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
        GetZeroTrustAccessApplicationPolicyExcludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessApplicationPolicyExcludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessApplicationPolicyExcludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessApplicationPolicyExcludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessApplicationPolicyExcludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessApplicationPolicyExcludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessApplicationPolicyExcludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessApplicationPolicyExcludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessApplicationPolicyExcludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessApplicationPolicyExcludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessApplicationPolicyExcludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessApplicationPolicyExcludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessApplicationPolicyExcludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessApplicationPolicyExcludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessApplicationPolicyExcludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessApplicationPolicyExcludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessApplicationPolicyExcludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessApplicationPolicyExcludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessApplicationPolicyExcludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessApplicationPolicyExcludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessApplicationPolicyExcludeServiceToken.fromMap,
      ),
    );
  }
}
