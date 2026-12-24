// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_saml_config_sp_config_sp_certificate.dart';

class const InboundSamlConfigSpConfig({
  /// Callback URI where responses from IDP are handled. Must start with `https://`.
  final pulumi.Input<String?>? callbackUri,

  /// (Output)
  /// The IDP's certificate data to verify the signature in the SAMLResponse issued by the IDP.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedSpConfigSpCertificates"&gt;&lt;/a&gt;The `spCertificates` block contains:
  final pulumi.Input<List<InboundSamlConfigSpConfigSpCertificate>?>?
  spCertificates,

  /// Unique identifier for all SAML entities.
  final pulumi.Input<String?>? spEntityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callbackUri': ?callbackUri,
      'spCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundSamlConfigSpConfigSpCertificate>,
            List<Map<String, dynamic>>
          >(
            spCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  InboundSamlConfigSpConfigSpCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spEntityId': ?spEntityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callbackUri: pulumi.decodeOptionalInput(
        map['callbackUri'],
        pulumi.decodeString,
      ),
      spCertificates: pulumi.decodeOptionalInput(
        map['spCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          InboundSamlConfigSpConfigSpCertificate.fromMap,
        ),
      ),
      spEntityId: pulumi.decodeOptionalInput(
        map['spEntityId'],
        pulumi.decodeString,
      ),
    );
  }
}
