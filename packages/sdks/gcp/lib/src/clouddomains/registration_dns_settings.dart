// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registration_dns_settings_custom_dns.dart';
import 'registration_dns_settings_glue_record.dart';

class const RegistrationDnsSettings({
  /// Configuration for an arbitrary DNS provider.
  /// Structure is documented below.
  final pulumi.Input<RegistrationDnsSettingsCustomDns?>? customDns,

  /// The list of glue records for this Registration. Commonly empty.
  /// Structure is documented below.
  final pulumi.Input<List<RegistrationDnsSettingsGlueRecord>?>? glueRecords,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDns':
          ?pulumi.Input.mapOptionalInputValue<
            RegistrationDnsSettingsCustomDns,
            Map<String, dynamic>
          >(customDns, (value) => value.toMap()),
      'glueRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistrationDnsSettingsGlueRecord>,
            List<Map<String, dynamic>>
          >(
            glueRecords,
            (value) =>
                pulumi.Input.encodeList<
                  RegistrationDnsSettingsGlueRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDns: pulumi.decodeOptionalObjectInput(
        map['customDns'],
        RegistrationDnsSettingsCustomDns.fromMap,
      ),
      glueRecords: pulumi.decodeOptionalInput(
        map['glueRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistrationDnsSettingsGlueRecord.fromMap,
        ),
      ),
    );
  }
}
