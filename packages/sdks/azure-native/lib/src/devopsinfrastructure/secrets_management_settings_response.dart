// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The secret management settings of the machines in the pool.
class const SecretsManagementSettingsResponse({
  /// Where to store certificates on the machine.
  final pulumi.Input<String?>? certificateStoreLocation,

  /// Name of the certificate store to use on the machine, currently 'My' and 'Root' are supported.
  final pulumi.Input<String?>? certificateStoreName,

  /// Defines if the key of the certificates should be exportable.
  required final pulumi.Input<bool> keyExportable,

  /// The list of certificates to install on all machines in the pool.
  required final pulumi.Input<List<String>> observedCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateStoreLocation': ?certificateStoreLocation,
      'certificateStoreName': ?certificateStoreName,
      'keyExportable': keyExportable,
      'observedCertificates': observedCertificates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateStoreLocation: pulumi.decodeOptionalInput(
        map['certificateStoreLocation'],
        pulumi.decodeString,
      ),
      certificateStoreName: pulumi.decodeOptionalInput(
        map['certificateStoreName'],
        pulumi.decodeString,
      ),
      keyExportable: pulumi.decodeInput(
        map['keyExportable'],
        pulumi.decodeBool,
      ),
      observedCertificates: pulumi.decodeInput(
        map['observedCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
