// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_policy_exclude_auth_context.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_auth_method.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_azure_ad.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_common_name.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_device_posture.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_email.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_email_domain.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_email_list.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_external_evaluation.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_geo.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_github_organization.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_group.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_gsuite.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_ip.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_ip_list.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_linked_app_token.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_login_method.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_oidc.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_okta.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_saml.dart';
import 'get_zero_trust_access_applications_result_policy_exclude_service_token.dart';

class const GetZeroTrustAccessApplicationsResultPolicyExclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeAuthContext
  >
  authContext,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeAuthMethod
  >
  authMethod,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeAzureAd
  >
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeCommonName
  >
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeDevicePosture
  >
  devicePosture,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeEmail
  >
  email,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeEmailDomain
  >
  emailDomain,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeEmailList
  >
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeGeo
  >
  geo,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeGroup
  >
  group,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeGsuite
  >
  gsuite,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeIp
  >
  ip,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeIpList
  >
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeLoginMethod
  >
  loginMethod,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeOidc
  >
  oidc,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeOkta
  >
  okta,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeSaml
  >
  saml,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyExcludeServiceToken
  >
  serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyExcludeServiceToken,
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
        GetZeroTrustAccessApplicationsResultPolicyExcludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeExternalEvaluation
            .fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeGithubOrganization
            .fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessApplicationsResultPolicyExcludeServiceToken.fromMap,
      ),
    );
  }
}
