// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_deployment_properties_ogg_data_group_roles_mapping.dart';

class const GoldengateDeploymentPropertiesOggData({
  /// The Goldengate deployment console password in plain text.
  final pulumi.Input<String?>? adminPassword,

  /// Input only. The Goldengate deployment console password secret version.
  final pulumi.Input<String?>? adminPasswordSecretVersion,

  /// The Goldengate deployment console username.
  required final pulumi.Input<String> adminUsername,

  /// (Output)
  /// The certificate of the GoldengateDeployment.
  final pulumi.Input<String?>? certificate,

  /// (Output)
  /// The credential store of the GoldengateDeployment.
  /// Possible values:
  /// GOLDENGATE
  /// IAM
  final pulumi.Input<String?>? credentialStore,

  /// The name given to the Goldengate service deployment. The name must be 1 to
  /// 32 characters long, must contain only alphanumeric characters and must
  /// start with a letter.
  required final pulumi.Input<String> deployment,

  /// The group to roles mapping of the GoldengateDeployment.
  /// Structure is documented below.
  final pulumi.Input<GoldengateDeploymentPropertiesOggDataGroupRolesMapping?>?
  groupRolesMapping,

  /// (Output)
  /// The identity domain id of the GoldengateDeployment.
  final pulumi.Input<String?>? identityDomainId,

  /// Version of OGG
  final pulumi.Input<String?>? oggVersion,

  /// (Output)
  /// The password secret id of the GoldengateDeployment.
  final pulumi.Input<String?>? passwordSecretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': ?adminPassword,
      'adminPasswordSecretVersion': ?adminPasswordSecretVersion,
      'adminUsername': adminUsername,
      'certificate': ?certificate,
      'credentialStore': ?credentialStore,
      'deployment': deployment,
      'groupRolesMapping':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateDeploymentPropertiesOggDataGroupRolesMapping,
            Map<String, dynamic>
          >(groupRolesMapping, (value) => value.toMap()),
      'identityDomainId': ?identityDomainId,
      'oggVersion': ?oggVersion,
      'passwordSecretId': ?passwordSecretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminPasswordSecretVersion: pulumi.decodeOptionalInput(
        map['adminPasswordSecretVersion'],
        pulumi.decodeString,
      ),
      adminUsername: pulumi.decodeInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      credentialStore: pulumi.decodeOptionalInput(
        map['credentialStore'],
        pulumi.decodeString,
      ),
      deployment: pulumi.decodeInput(map['deployment'], pulumi.decodeString),
      groupRolesMapping: pulumi.decodeOptionalObjectInput(
        map['groupRolesMapping'],
        GoldengateDeploymentPropertiesOggDataGroupRolesMapping.fromMap,
      ),
      identityDomainId: pulumi.decodeOptionalInput(
        map['identityDomainId'],
        pulumi.decodeString,
      ),
      oggVersion: pulumi.decodeOptionalInput(
        map['oggVersion'],
        pulumi.decodeString,
      ),
      passwordSecretId: pulumi.decodeOptionalInput(
        map['passwordSecretId'],
        pulumi.decodeString,
      ),
    );
  }
}
