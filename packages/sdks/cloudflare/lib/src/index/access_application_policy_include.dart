// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_application_policy_include_auth_context.dart';
import 'access_application_policy_include_auth_method.dart';
import 'access_application_policy_include_azure_ad.dart';
import 'access_application_policy_include_common_name.dart';
import 'access_application_policy_include_device_posture.dart';
import 'access_application_policy_include_email.dart';
import 'access_application_policy_include_email_domain.dart';
import 'access_application_policy_include_email_list.dart';
import 'access_application_policy_include_external_evaluation.dart';
import 'access_application_policy_include_geo.dart';
import 'access_application_policy_include_github_organization.dart';
import 'access_application_policy_include_group.dart';
import 'access_application_policy_include_gsuite.dart';
import 'access_application_policy_include_ip.dart';
import 'access_application_policy_include_ip_list.dart';
import 'access_application_policy_include_linked_app_token.dart';
import 'access_application_policy_include_login_method.dart';
import 'access_application_policy_include_oidc.dart';
import 'access_application_policy_include_okta.dart';
import 'access_application_policy_include_saml.dart';
import 'access_application_policy_include_service_token.dart';

class const AccessApplicationPolicyInclude({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<AccessApplicationPolicyIncludeAuthContext?>? authContext,
  final pulumi.Input<AccessApplicationPolicyIncludeAuthMethod?>? authMethod,
  final pulumi.Input<AccessApplicationPolicyIncludeAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<AccessApplicationPolicyIncludeCommonName?>? commonName,
  final pulumi.Input<AccessApplicationPolicyIncludeDevicePosture?>?
  devicePosture,
  final pulumi.Input<AccessApplicationPolicyIncludeEmail?>? email,
  final pulumi.Input<AccessApplicationPolicyIncludeEmailDomain?>? emailDomain,
  final pulumi.Input<AccessApplicationPolicyIncludeEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<AccessApplicationPolicyIncludeExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<AccessApplicationPolicyIncludeGeo?>? geo,
  final pulumi.Input<AccessApplicationPolicyIncludeGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<AccessApplicationPolicyIncludeGroup?>? group,
  final pulumi.Input<AccessApplicationPolicyIncludeGsuite?>? gsuite,
  final pulumi.Input<AccessApplicationPolicyIncludeIp?>? ip,
  final pulumi.Input<AccessApplicationPolicyIncludeIpList?>? ipList,
  final pulumi.Input<AccessApplicationPolicyIncludeLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<AccessApplicationPolicyIncludeLoginMethod?>? loginMethod,
  final pulumi.Input<AccessApplicationPolicyIncludeOidc?>? oidc,
  final pulumi.Input<AccessApplicationPolicyIncludeOkta?>? okta,
  final pulumi.Input<AccessApplicationPolicyIncludeSaml?>? saml,
  final pulumi.Input<AccessApplicationPolicyIncludeServiceToken?>? serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyIncludeServiceToken,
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
        AccessApplicationPolicyIncludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        AccessApplicationPolicyIncludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        AccessApplicationPolicyIncludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        AccessApplicationPolicyIncludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        AccessApplicationPolicyIncludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        AccessApplicationPolicyIncludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        AccessApplicationPolicyIncludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        AccessApplicationPolicyIncludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        AccessApplicationPolicyIncludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        AccessApplicationPolicyIncludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        AccessApplicationPolicyIncludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        AccessApplicationPolicyIncludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        AccessApplicationPolicyIncludeGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        AccessApplicationPolicyIncludeIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        AccessApplicationPolicyIncludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        AccessApplicationPolicyIncludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        AccessApplicationPolicyIncludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        AccessApplicationPolicyIncludeOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        AccessApplicationPolicyIncludeOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        AccessApplicationPolicyIncludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        AccessApplicationPolicyIncludeServiceToken.fromMap,
      ),
    );
  }
}
