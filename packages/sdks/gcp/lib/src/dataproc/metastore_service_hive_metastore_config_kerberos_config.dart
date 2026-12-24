// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_service_hive_metastore_config_kerberos_config_keytab.dart';

class const MetastoreServiceHiveMetastoreConfigKerberosConfig({
  /// A Kerberos keytab file that can be used to authenticate a service principal with a Kerberos Key Distribution Center (KDC).
  /// Structure is documented below.
  required final pulumi.Input<
    MetastoreServiceHiveMetastoreConfigKerberosConfigKeytab
  >
  keytab,

  /// A Cloud Storage URI that specifies the path to a krb5.conf file. It is of the form gs://{bucket_name}/path/to/krb5.conf, although the file does not need to be named krb5.conf explicitly.
  required final pulumi.Input<String> krb5ConfigGcsUri,

  /// A Kerberos principal that exists in the both the keytab the KDC to authenticate as. A typical principal is of the form "primary/instance@REALM", but there is no exact format.
  required final pulumi.Input<String> principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keytab':
          pulumi.Input.mapInputValue<
            MetastoreServiceHiveMetastoreConfigKerberosConfigKeytab,
            Map<String, dynamic>
          >(keytab, (value) => value.toMap()),
      'krb5ConfigGcsUri': krb5ConfigGcsUri,
      'principal': principal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keytab: pulumi.decodeObjectInput(
        map['keytab'],
        MetastoreServiceHiveMetastoreConfigKerberosConfigKeytab.fromMap,
      ),
      krb5ConfigGcsUri: pulumi.decodeInput(
        map['krb5ConfigGcsUri'],
        pulumi.decodeString,
      ),
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
    );
  }
}
