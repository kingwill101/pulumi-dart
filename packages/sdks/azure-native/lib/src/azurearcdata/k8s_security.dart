// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'k8s_active_directory.dart';
import 'k8stransparent_data_encryption.dart';

/// The kubernetes security information.
class const K8sSecurity({
  /// The kubernetes active directory information.
  final pulumi.Input<K8sActiveDirectory?>? activeDirectory,

  /// Admin login secret key
  final pulumi.Input<String?>? adminLoginSecret,

  /// Service certificate secret used
  final pulumi.Input<String?>? serviceCertificateSecret,

  /// Transparent data encryption information.
  final pulumi.Input<K8stransparentDataEncryption?>? transparentDataEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            K8sActiveDirectory,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'adminLoginSecret': ?adminLoginSecret,
      'serviceCertificateSecret': ?serviceCertificateSecret,
      'transparentDataEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            K8stransparentDataEncryption,
            Map<String, dynamic>
          >(transparentDataEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalObjectInput(
        map['activeDirectory'],
        K8sActiveDirectory.fromMap,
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
        K8stransparentDataEncryption.fromMap,
      ),
    );
  }
}
