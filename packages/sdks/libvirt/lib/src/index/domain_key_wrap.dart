// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_key_wrap_cipher.dart';

class const DomainKeyWrap({
  /// Defines the cipher algorithms used for key wrapping in the domain.
  final pulumi.Input<List<DomainKeyWrapCipher>?>? ciphers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciphers':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainKeyWrapCipher>,
            List<Map<String, dynamic>>
          >(
            ciphers,
            (value) =>
                pulumi.Input.encodeList<
                  DomainKeyWrapCipher,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciphers: pulumi.decodeOptionalInput(
        map['ciphers'],
        (value) => pulumi.decodeObjectList(value, DomainKeyWrapCipher.fromMap),
      ),
    );
  }
}
