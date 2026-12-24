// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_metastore_v1alpha.dart';

/// Configuration information for a Kerberos principal.
class const KerberosConfigMetastoreV1alpha({
  /// A Kerberos keytab file that can be used to authenticate a service principal with a Kerberos Key Distribution Center (KDC).
  final pulumi.Input<SecretMetastoreV1alpha?>? keytab,

  /// A Cloud Storage URI that specifies the path to a krb5.conf file. It is of the form gs://{bucket_name}/path/to/krb5.conf, although the file does not need to be named krb5.conf explicitly.
  final pulumi.Input<String?>? krb5ConfigGcsUri,

  /// A Kerberos principal that exists in the both the keytab the KDC to authenticate as. A typical principal is of the form primary/instance@REALM, but there is no exact format.
  final pulumi.Input<String?>? principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keytab':
          ?pulumi.Input.mapOptionalInputValue<
            SecretMetastoreV1alpha,
            Map<String, dynamic>
          >(keytab, (value) => value.toMap()),
      'krb5ConfigGcsUri': ?krb5ConfigGcsUri,
      'principal': ?principal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keytab: pulumi.decodeOptionalObjectInput(
        map['keytab'],
        SecretMetastoreV1alpha.fromMap,
      ),
      krb5ConfigGcsUri: pulumi.decodeOptionalInput(
        map['krb5ConfigGcsUri'],
        pulumi.decodeString,
      ),
      principal: pulumi.decodeOptionalInput(
        map['principal'],
        pulumi.decodeString,
      ),
    );
  }
}
