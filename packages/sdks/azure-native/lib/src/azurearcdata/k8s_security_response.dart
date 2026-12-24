// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'k8s_active_directory_response.dart';
import 'k8stransparent_data_encryption_response.dart';

/// The kubernetes security information.
class const K8sSecurityResponse({
  /// The kubernetes active directory information.
  final pulumi.Input<K8sActiveDirectoryResponse?>? activeDirectory,

  /// Admin login secret key
  final pulumi.Input<String?>? adminLoginSecret,

  /// Service certificate secret used
  final pulumi.Input<String?>? serviceCertificateSecret,

  /// Transparent data encryption information.
  final pulumi.Input<K8stransparentDataEncryptionResponse?>?
  transparentDataEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            K8sActiveDirectoryResponse,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'adminLoginSecret': ?adminLoginSecret,
      'serviceCertificateSecret': ?serviceCertificateSecret,
      'transparentDataEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            K8stransparentDataEncryptionResponse,
            Map<String, dynamic>
          >(transparentDataEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalObjectInput(
        map['activeDirectory'],
        K8sActiveDirectoryResponse.fromMap,
      ),
      adminLoginSecret: pulumi.decodeOptionalInput(
        map['adminLoginSecret'],
        pulumi.decodeString,
      ),
      serviceCertificateSecret: pulumi.decodeOptionalInput(
        map['serviceCertificateSecret'],
        pulumi.decodeString,
      ),
      transparentDataEncryption: pulumi.decodeOptionalObjectInput(
        map['transparentDataEncryption'],
        K8stransparentDataEncryptionResponse.fromMap,
      ),
    );
  }
}
