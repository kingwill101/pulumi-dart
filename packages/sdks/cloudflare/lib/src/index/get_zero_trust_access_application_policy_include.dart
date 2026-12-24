// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_application_policy_include_auth_context.dart';
import 'get_zero_trust_access_application_policy_include_auth_method.dart';
import 'get_zero_trust_access_application_policy_include_azure_ad.dart';
import 'get_zero_trust_access_application_policy_include_common_name.dart';
import 'get_zero_trust_access_application_policy_include_device_posture.dart';
import 'get_zero_trust_access_application_policy_include_email.dart';
import 'get_zero_trust_access_application_policy_include_email_domain.dart';
import 'get_zero_trust_access_application_policy_include_email_list.dart';
import 'get_zero_trust_access_application_policy_include_external_evaluation.dart';
import 'get_zero_trust_access_application_policy_include_geo.dart';
import 'get_zero_trust_access_application_policy_include_github_organization.dart';
import 'get_zero_trust_access_application_policy_include_group.dart';
import 'get_zero_trust_access_application_policy_include_gsuite.dart';
import 'get_zero_trust_access_application_policy_include_ip.dart';
import 'get_zero_trust_access_application_policy_include_ip_list.dart';
import 'get_zero_trust_access_application_policy_include_linked_app_token.dart';
import 'get_zero_trust_access_application_policy_include_login_method.dart';
import 'get_zero_trust_access_application_policy_include_oidc.dart';
import 'get_zero_trust_access_application_policy_include_okta.dart';
import 'get_zero_trust_access_application_policy_include_saml.dart';
import 'get_zero_trust_access_application_policy_include_service_token.dart';

class const GetZeroTrustAccessApplicationPolicyInclude({
  /// An empty object which matches on all service tokens.
  required final pulumi.Input<Map<String, dynamic>> anyValidServiceToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeAuthContext
  >
  authContext,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeAuthMethod
  >
  authMethod,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeAzureAd>
  azureAd,
  required final pulumi.Input<Map<String, dynamic>> certificate,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeCommonName
  >
  commonName,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeDevicePosture
  >
  devicePosture,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeEmail>
  email,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeEmailDomain
  >
  emailDomain,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeEmailList
  >
  emailList,

  /// An empty object which matches on all users.
  required final pulumi.Input<Map<String, dynamic>> everyone,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeExternalEvaluation
  >
  externalEvaluation,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeGeo>
  geo,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeGithubOrganization
  >
  githubOrganization,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeGroup>
  group,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeGsuite>
  gsuite,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeIp> ip,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeIpList>
  ipList,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeLinkedAppToken
  >
  linkedAppToken,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeLoginMethod
  >
  loginMethod,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeOidc>
  oidc,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeOkta>
  okta,
  required final pulumi.Input<GetZeroTrustAccessApplicationPolicyIncludeSaml>
  saml,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationPolicyIncludeServiceToken
  >
  serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': anyValidServiceToken,
      'authContext':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': certificate,
      'commonName':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': everyone,
      'externalEvaluation':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationPolicyIncludeServiceToken,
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
        GetZeroTrustAccessApplicationPolicyIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeObjectInput(
        map['authMethod'],
        GetZeroTrustAccessApplicationPolicyIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeObjectInput(
        map['azureAd'],
        GetZeroTrustAccessApplicationPolicyIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GetZeroTrustAccessApplicationPolicyIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeObjectInput(
        map['devicePosture'],
        GetZeroTrustAccessApplicationPolicyIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeObjectInput(
        map['email'],
        GetZeroTrustAccessApplicationPolicyIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeObjectInput(
        map['emailDomain'],
        GetZeroTrustAccessApplicationPolicyIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeObjectInput(
        map['emailList'],
        GetZeroTrustAccessApplicationPolicyIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeObjectInput(
        map['externalEvaluation'],
        GetZeroTrustAccessApplicationPolicyIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeObjectInput(
        map['geo'],
        GetZeroTrustAccessApplicationPolicyIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeObjectInput(
        map['githubOrganization'],
        GetZeroTrustAccessApplicationPolicyIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeObjectInput(
        map['group'],
        GetZeroTrustAccessApplicationPolicyIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeObjectInput(
        map['gsuite'],
        GetZeroTrustAccessApplicationPolicyIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessApplicationPolicyIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeObjectInput(
        map['ipList'],
        GetZeroTrustAccessApplicationPolicyIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeObjectInput(
        map['linkedAppToken'],
        GetZeroTrustAccessApplicationPolicyIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeObjectInput(
        map['loginMethod'],
        GetZeroTrustAccessApplicationPolicyIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeObjectInput(
        map['oidc'],
        GetZeroTrustAccessApplicationPolicyIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeObjectInput(
        map['okta'],
        GetZeroTrustAccessApplicationPolicyIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeObjectInput(
        map['saml'],
        GetZeroTrustAccessApplicationPolicyIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeObjectInput(
        map['serviceToken'],
        GetZeroTrustAccessApplicationPolicyIncludeServiceToken.fromMap,
      ),
    );
  }
}
