// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_config_x509_config_key_usage_base_key_usage.dart';
import 'certificate_config_x509_config_key_usage_extended_key_usage.dart';
import 'certificate_config_x509_config_key_usage_unknown_extended_key_usage.dart';

class const CertificateConfigX509ConfigKeyUsage({
  /// Describes high-level ways in which a key may be used.
  /// Structure is documented below.
  required final pulumi.Input<CertificateConfigX509ConfigKeyUsageBaseKeyUsage>
  baseKeyUsage,

  /// Describes high-level ways in which a key may be used.
  /// Structure is documented below.
  required final pulumi.Input<
    CertificateConfigX509ConfigKeyUsageExtendedKeyUsage
  >
  extendedKeyUsage,

  /// An ObjectId specifies an object identifier (OID). These provide context and describe types in ASN.1 messages.
  /// Structure is documented below.
  final pulumi.Input<
    List<CertificateConfigX509ConfigKeyUsageUnknownExtendedKeyUsage>?
  >?
  unknownExtendedKeyUsages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseKeyUsage':
          pulumi.Input.mapInputValue<
            CertificateConfigX509ConfigKeyUsageBaseKeyUsage,
            Map<String, dynamic>
          >(baseKeyUsage, (value) => value.toMap()),
      'extendedKeyUsage':
          pulumi.Input.mapInputValue<
            CertificateConfigX509ConfigKeyUsageExtendedKeyUsage,
            Map<String, dynamic>
          >(extendedKeyUsage, (value) => value.toMap()),
      'unknownExtendedKeyUsages':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateConfigX509ConfigKeyUsageUnknownExtendedKeyUsage>,
            List<Map<String, dynamic>>
          >(
            unknownExtendedKeyUsages,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateConfigX509ConfigKeyUsageUnknownExtendedKeyUsage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseKeyUsage: pulumi.decodeObjectInput(
        map['baseKeyUsage'],
        CertificateConfigX509ConfigKeyUsageBaseKeyUsage.fromMap,
      ),
      extendedKeyUsage: pulumi.decodeObjectInput(
        map['extendedKeyUsage'],
        CertificateConfigX509ConfigKeyUsageExtendedKeyUsage.fromMap,
      ),
      unknownExtendedKeyUsages: pulumi.decodeOptionalInput(
        map['unknownExtendedKeyUsages'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateConfigX509ConfigKeyUsageUnknownExtendedKeyUsage.fromMap,
        ),
      ),
    );
  }
}
