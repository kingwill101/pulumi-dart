// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_policy_include_auth_context.dart';
import 'get_zero_trust_access_applications_result_policy_include_auth_method.dart';
import 'get_zero_trust_access_applications_result_policy_include_azure_ad.dart';
import 'get_zero_trust_access_applications_result_policy_include_common_name.dart';
import 'get_zero_trust_access_applications_result_policy_include_device_posture.dart';
import 'get_zero_trust_access_applications_result_policy_include_email.dart';
import 'get_zero_trust_access_applications_result_policy_include_email_domain.dart';
import 'get_zero_trust_access_applications_result_policy_include_email_list.dart';
import 'get_zero_trust_access_applications_result_policy_include_external_evaluation.dart';
import 'get_zero_trust_access_applications_result_policy_include_geo.dart';
import 'get_zero_trust_access_applications_result_policy_include_github_organization.dart';
import 'get_zero_trust_access_applications_result_policy_include_group.dart';
import 'get_zero_trust_access_applications_result_policy_include_gsuite.dart';
import 'get_zero_trust_access_applications_result_policy_include_ip.dart';
import 'get_zero_trust_access_applications_result_policy_include_ip_list.dart';
import 'get_zero_trust_access_applications_result_policy_include_linked_app_token.dart';
import 'get_zero_trust_access_applications_result_policy_include_login_method.dart';
import 'get_zero_trust_access_applications_result_policy_include_oidc.dart';
import 'get_zero_trust_access_applications_result_policy_include_okta.dart';
import 'get_zero_trust_access_applications_result_policy_include_saml.dart';
import 'get_zero_trust_access_applications_result_policy_include_service_token.dart';

class const GetZeroTrustAccessApplicationsResultPolicyInclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeAuthContext
  >
  authContext,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeAuthMethod
  >
  authMethod,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeAzureAd
  >
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeCommonName
  >
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeDevicePosture
  >
  devicePosture,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeEmail
  >
  email,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeEmailDomain
  >
  emailDomain,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeEmailList
  >
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeGeo
  >
  geo,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeGroup
  >
  group,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeGsuite
  >
  gsuite,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeIp
  >
  ip,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeIpList
  >
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeLoginMethod
  >
  loginMethod,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeOidc
  >
  oidc,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeOkta
  >
  okta,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeSaml
  >
  saml,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyIncludeServiceToken
  >
  serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyIncludeServiceToken,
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
        GetZeroTrustAccessApplicationsResultPolicyIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeExternalEvaluation
            .fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeGithubOrganization
            .fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessApplicationsResultPolicyIncludeServiceToken.fromMap,
      ),
    );
  }
}
