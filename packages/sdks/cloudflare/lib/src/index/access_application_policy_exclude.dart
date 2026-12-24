// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_application_policy_exclude_auth_context.dart';
import 'access_application_policy_exclude_auth_method.dart';
import 'access_application_policy_exclude_azure_ad.dart';
import 'access_application_policy_exclude_common_name.dart';
import 'access_application_policy_exclude_device_posture.dart';
import 'access_application_policy_exclude_email.dart';
import 'access_application_policy_exclude_email_domain.dart';
import 'access_application_policy_exclude_email_list.dart';
import 'access_application_policy_exclude_external_evaluation.dart';
import 'access_application_policy_exclude_geo.dart';
import 'access_application_policy_exclude_github_organization.dart';
import 'access_application_policy_exclude_group.dart';
import 'access_application_policy_exclude_gsuite.dart';
import 'access_application_policy_exclude_ip.dart';
import 'access_application_policy_exclude_ip_list.dart';
import 'access_application_policy_exclude_linked_app_token.dart';
import 'access_application_policy_exclude_login_method.dart';
import 'access_application_policy_exclude_oidc.dart';
import 'access_application_policy_exclude_okta.dart';
import 'access_application_policy_exclude_saml.dart';
import 'access_application_policy_exclude_service_token.dart';

class const AccessApplicationPolicyExclude({
  /// An empty object which matches on all service tokens.
  final pulumi.Input<Map<String, dynamic>?>? anyValidServiceToken,
  final pulumi.Input<AccessApplicationPolicyExcludeAuthContext?>? authContext,
  final pulumi.Input<AccessApplicationPolicyExcludeAuthMethod?>? authMethod,
  final pulumi.Input<AccessApplicationPolicyExcludeAzureAd?>? azureAd,
  final pulumi.Input<Map<String, dynamic>?>? certificate,
  final pulumi.Input<AccessApplicationPolicyExcludeCommonName?>? commonName,
  final pulumi.Input<AccessApplicationPolicyExcludeDevicePosture?>?
  devicePosture,
  final pulumi.Input<AccessApplicationPolicyExcludeEmail?>? email,
  final pulumi.Input<AccessApplicationPolicyExcludeEmailDomain?>? emailDomain,
  final pulumi.Input<AccessApplicationPolicyExcludeEmailList?>? emailList,

  /// An empty object which matches on all users.
  final pulumi.Input<Map<String, dynamic>?>? everyone,
  final pulumi.Input<AccessApplicationPolicyExcludeExternalEvaluation?>?
  externalEvaluation,
  final pulumi.Input<AccessApplicationPolicyExcludeGeo?>? geo,
  final pulumi.Input<AccessApplicationPolicyExcludeGithubOrganization?>?
  githubOrganization,
  final pulumi.Input<AccessApplicationPolicyExcludeGroup?>? group,
  final pulumi.Input<AccessApplicationPolicyExcludeGsuite?>? gsuite,
  final pulumi.Input<AccessApplicationPolicyExcludeIp?>? ip,
  final pulumi.Input<AccessApplicationPolicyExcludeIpList?>? ipList,
  final pulumi.Input<AccessApplicationPolicyExcludeLinkedAppToken?>?
  linkedAppToken,
  final pulumi.Input<AccessApplicationPolicyExcludeLoginMethod?>? loginMethod,
  final pulumi.Input<AccessApplicationPolicyExcludeOidc?>? oidc,
  final pulumi.Input<AccessApplicationPolicyExcludeOkta?>? okta,
  final pulumi.Input<AccessApplicationPolicyExcludeSaml?>? saml,
  final pulumi.Input<AccessApplicationPolicyExcludeServiceToken?>? serviceToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyValidServiceToken': ?anyValidServiceToken,
      'authContext':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeAuthContext,
            Map<String, dynamic>
          >(authContext, (value) => value.toMap()),
      'authMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeAuthMethod,
            Map<String, dynamic>
          >(authMethod, (value) => value.toMap()),
      'azureAd':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeAzureAd,
            Map<String, dynamic>
          >(azureAd, (value) => value.toMap()),
      'certificate': ?certificate,
      'commonName':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeCommonName,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'devicePosture':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeDevicePosture,
            Map<String, dynamic>
          >(devicePosture, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'emailDomain':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeEmailDomain,
            Map<String, dynamic>
          >(emailDomain, (value) => value.toMap()),
      'emailList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeEmailList,
            Map<String, dynamic>
          >(emailList, (value) => value.toMap()),
      'everyone': ?everyone,
      'externalEvaluation':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeExternalEvaluation,
            Map<String, dynamic>
          >(externalEvaluation, (value) => value.toMap()),
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeGeo,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'githubOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeGithubOrganization,
            Map<String, dynamic>
          >(githubOrganization, (value) => value.toMap()),
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'gsuite':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeGsuite,
            Map<String, dynamic>
          >(gsuite, (value) => value.toMap()),
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'ipList':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeIpList,
            Map<String, dynamic>
          >(ipList, (value) => value.toMap()),
      'linkedAppToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeLinkedAppToken,
            Map<String, dynamic>
          >(linkedAppToken, (value) => value.toMap()),
      'loginMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeLoginMethod,
            Map<String, dynamic>
          >(loginMethod, (value) => value.toMap()),
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'okta':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeOkta,
            Map<String, dynamic>
          >(okta, (value) => value.toMap()),
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'serviceToken':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyExcludeServiceToken,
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
        AccessApplicationPolicyExcludeAuthContext.fromMap,
      ),
      authMethod: pulumi.decodeOptionalObjectInput(
        map['authMethod'],
        AccessApplicationPolicyExcludeAuthMethod.fromMap,
      ),
      azureAd: pulumi.decodeOptionalObjectInput(
        map['azureAd'],
        AccessApplicationPolicyExcludeAzureAd.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      commonName: pulumi.decodeOptionalObjectInput(
        map['commonName'],
        AccessApplicationPolicyExcludeCommonName.fromMap,
      ),
      devicePosture: pulumi.decodeOptionalObjectInput(
        map['devicePosture'],
        AccessApplicationPolicyExcludeDevicePosture.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        AccessApplicationPolicyExcludeEmail.fromMap,
      ),
      emailDomain: pulumi.decodeOptionalObjectInput(
        map['emailDomain'],
        AccessApplicationPolicyExcludeEmailDomain.fromMap,
      ),
      emailList: pulumi.decodeOptionalObjectInput(
        map['emailList'],
        AccessApplicationPolicyExcludeEmailList.fromMap,
      ),
      everyone: pulumi.decodeOptionalInput(
        map['everyone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      externalEvaluation: pulumi.decodeOptionalObjectInput(
        map['externalEvaluation'],
        AccessApplicationPolicyExcludeExternalEvaluation.fromMap,
      ),
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        AccessApplicationPolicyExcludeGeo.fromMap,
      ),
      githubOrganization: pulumi.decodeOptionalObjectInput(
        map['githubOrganization'],
        AccessApplicationPolicyExcludeGithubOrganization.fromMap,
      ),
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        AccessApplicationPolicyExcludeGroup.fromMap,
      ),
      gsuite: pulumi.decodeOptionalObjectInput(
        map['gsuite'],
        AccessApplicationPolicyExcludeGsuite.fromMap,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        AccessApplicationPolicyExcludeIp.fromMap,
      ),
      ipList: pulumi.decodeOptionalObjectInput(
        map['ipList'],
        AccessApplicationPolicyExcludeIpList.fromMap,
      ),
      linkedAppToken: pulumi.decodeOptionalObjectInput(
        map['linkedAppToken'],
        AccessApplicationPolicyExcludeLinkedAppToken.fromMap,
      ),
      loginMethod: pulumi.decodeOptionalObjectInput(
        map['loginMethod'],
        AccessApplicationPolicyExcludeLoginMethod.fromMap,
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        AccessApplicationPolicyExcludeOidc.fromMap,
      ),
      okta: pulumi.decodeOptionalObjectInput(
        map['okta'],
        AccessApplicationPolicyExcludeOkta.fromMap,
      ),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        AccessApplicationPolicyExcludeSaml.fromMap,
      ),
      serviceToken: pulumi.decodeOptionalObjectInput(
        map['serviceToken'],
        AccessApplicationPolicyExcludeServiceToken.fromMap,
      ),
    );
  }
}
