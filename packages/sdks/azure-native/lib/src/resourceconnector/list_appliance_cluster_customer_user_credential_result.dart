// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_credential_kubeconfig_response.dart';
import 'sshkey_response.dart';

/// Result data returned by listApplianceClusterCustomerUserCredential.
class const ListApplianceClusterCustomerUserCredentialResult({
  /// The list of appliance kubeconfigs.
  final List<ApplianceCredentialKubeconfigResponse>? kubeconfigs,

  /// Map of Customer User Public and Private SSH Keys
  final Map<String, SSHKeyResponse>? sshKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubeconfigs': ?switch (kubeconfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplianceCredentialKubeconfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sshKeys': ?switch (sshKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<SSHKeyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeconfigs: pulumi.decodeOptional(
        map['kubeconfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplianceCredentialKubeconfigResponse.fromMap,
        ),
      ),
      sshKeys: pulumi.decodeOptional(
        map['sshKeys'],
        (value) => pulumi.decodeObjectMap(value, SSHKeyResponse.fromMap),
      ),
    );
  }
}
