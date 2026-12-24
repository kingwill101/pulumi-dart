// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registration_dns_settings_custom_dns_ds_record.dart';

class const RegistrationDnsSettingsCustomDns({
  /// The list of DS records for this domain, which are used to enable DNSSEC. The domain's DNS provider can provide
  /// the values to set here. If this field is empty, DNSSEC is disabled.
  /// Structure is documented below.
  final pulumi.Input<List<RegistrationDnsSettingsCustomDnsDsRecord>?>?
  dsRecords,

  /// Required. A list of name servers that store the DNS zone for this domain. Each name server is a domain
  /// name, with Unicode domain names expressed in Punycode format.
  required final pulumi.Input<List<String>> nameServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dsRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistrationDnsSettingsCustomDnsDsRecord>,
            List<Map<String, dynamic>>
          >(
            dsRecords,
            (value) =>
                pulumi.Input.encodeList<
                  RegistrationDnsSettingsCustomDnsDsRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nameServers': nameServers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dsRecords: pulumi.decodeOptionalInput(
        map['dsRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistrationDnsSettingsCustomDnsDsRecord.fromMap,
        ),
      ),
      nameServers: pulumi.decodeInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
