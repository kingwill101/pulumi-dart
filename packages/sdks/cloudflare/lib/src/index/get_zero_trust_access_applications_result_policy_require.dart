// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_policy_require_auth_context.dart';
import 'get_zero_trust_access_applications_result_policy_require_auth_method.dart';
import 'get_zero_trust_access_applications_result_policy_require_azure_ad.dart';
import 'get_zero_trust_access_applications_result_policy_require_common_name.dart';
import 'get_zero_trust_access_applications_result_policy_require_device_posture.dart';
import 'get_zero_trust_access_applications_result_policy_require_email.dart';
import 'get_zero_trust_access_applications_result_policy_require_email_domain.dart';
import 'get_zero_trust_access_applications_result_policy_require_email_list.dart';
import 'get_zero_trust_access_applications_result_policy_require_external_evaluation.dart';
import 'get_zero_trust_access_applications_result_policy_require_geo.dart';
import 'get_zero_trust_access_applications_result_policy_require_github_organization.dart';
import 'get_zero_trust_access_applications_result_policy_require_group.dart';
import 'get_zero_trust_access_applications_result_policy_require_gsuite.dart';
import 'get_zero_trust_access_applications_result_policy_require_ip.dart';
import 'get_zero_trust_access_applications_result_policy_require_ip_list.dart';
import 'get_zero_trust_access_applications_result_policy_require_linked_app_token.dart';
import 'get_zero_trust_access_applications_result_policy_require_login_method.dart';
import 'get_zero_trust_access_applications_result_policy_require_oidc.dart';
import 'get_zero_trust_access_applications_result_policy_require_okta.dart';
import 'get_zero_trust_access_applications_result_policy_require_saml.dart';
import 'get_zero_trust_access_applications_result_policy_require_service_token.dart';

class const GetZeroTrustAccessApplicationsResultPolicyRequire({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireAuthContext
  >
  authContext,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireAuthMethod
  >
  authMethod,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireAzureAd
  >
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireCommonName
  >
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireDevicePosture
  >
  devicePosture,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireEmail
  >
  email,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireEmailDomain
  >
  emailDomain,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireEmailList
  >
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireGeo
  >
  geo,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireGroup
  >
  group,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireGsuite
  >
  gsuite,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireIp
  >
  ip,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireIpList
  >
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireLoginMethod
  >
  loginMethod,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireOidc
  >
  oidc,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireOkta
  >
  okta,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireSaml
  >
  saml,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyRequireServiceToken
  >
  serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyRequireServiceToken,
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
        GetZeroTrustAccessApplicationsResultPolicyRequireAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessApplicationsResultPolicyRequireAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessApplicationsResultPolicyRequireAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessApplicationsResultPolicyRequireCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessApplicationsResultPolicyRequireDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessApplicationsResultPolicyRequireEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessApplicationsResultPolicyRequireEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessApplicationsResultPolicyRequireEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessApplicationsResultPolicyRequireExternalEvaluation
            .fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessApplicationsResultPolicyRequireGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessApplicationsResultPolicyRequireGithubOrganization
            .fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessApplicationsResultPolicyRequireGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessApplicationsResultPolicyRequireGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessApplicationsResultPolicyRequireIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessApplicationsResultPolicyRequireIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessApplicationsResultPolicyRequireLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessApplicationsResultPolicyRequireLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessApplicationsResultPolicyRequireOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessApplicationsResultPolicyRequireOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessApplicationsResultPolicyRequireSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessApplicationsResultPolicyRequireServiceToken.fromMap,
      ),
    );
  }
}
