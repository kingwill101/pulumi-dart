// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kerberos_config_dataproc_v1beta2.dart';

/// Security related configuration, including encryption, Kerberos, etc.
class const SecurityConfigDataprocV1beta2({
  /// Optional. Kerberos related configuration.
  final pulumi.Input<KerberosConfigDataprocV1beta2?>? kerberosConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kerberosConfig':
          ?pulumi.Input.mapOptionalInputValue<
            KerberosConfigDataprocV1beta2,
            Map<String, dynamic>
          >(kerberosConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kerberosConfig: pulumi.decodeOptionalObjectInput(
        map['kerberosConfig'],
        KerberosConfigDataprocV1beta2.fromMap,
      ),
    );
  }
}
