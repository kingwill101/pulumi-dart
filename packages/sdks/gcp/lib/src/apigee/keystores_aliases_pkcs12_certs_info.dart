// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keystores_aliases_pkcs12_certs_info_cert_info.dart';

class const KeystoresAliasesPkcs12CertsInfo({
  /// (Output)
  /// List of all properties in the object.
  /// Structure is documented below.
  final pulumi.Input<List<KeystoresAliasesPkcs12CertsInfoCertInfo>?>? certInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<KeystoresAliasesPkcs12CertsInfoCertInfo>,
            List<Map<String, dynamic>>
          >(
            certInfos,
            (value) =>
                pulumi.Input.encodeList<
                  KeystoresAliasesPkcs12CertsInfoCertInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certInfos: pulumi.decodeOptionalInput(
        map['certInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          KeystoresAliasesPkcs12CertsInfoCertInfo.fromMap,
        ),
      ),
    );
  }
}
