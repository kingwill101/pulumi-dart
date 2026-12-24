// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'k8s_active_directory_response_connector.dart';

/// The kubernetes active directory information.
class const K8sActiveDirectoryResponse({
  /// Account name for AAD
  final pulumi.Input<String?>? accountName,
  final pulumi.Input<K8sActiveDirectoryResponseConnector?>? connector,

  /// An array of encryption types
  final pulumi.Input<List<String>?>? encryptionTypes,

  /// Keytab secret used to authenticate with Active Directory.
  final pulumi.Input<String?>? keytabSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'connector':
          ?pulumi.Input.mapOptionalInputValue<
            K8sActiveDirectoryResponseConnector,
            Map<String, dynamic>
          >(connector, (value) => value.toMap()),
      'encryptionTypes': ?encryptionTypes,
      'keytabSecret': ?keytabSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      connector: pulumi.decodeOptionalObjectInput(
        map['connector'],
        K8sActiveDirectoryResponseConnector.fromMap,
      ),
      encryptionTypes: pulumi.decodeOptionalInput(
        map['encryptionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keytabSecret: pulumi.decodeOptionalInput(
        map['keytabSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
