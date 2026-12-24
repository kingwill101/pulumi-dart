// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sapdisk_configuration_response.dart';

/// Result data returned by getSapVirtualInstanceInvokeDiskConfigurations.
class const GetSapVirtualInstanceInvokeDiskConfigurationsResult({
  /// The disk configuration for the db volume. For HANA, Required volumes are: ['hana/data', 'hana/log', hana/shared', 'usr/sap', 'os'], Optional volume : ['backup'].
  final Map<String, SAPDiskConfigurationResponse>? volumeConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'volumeConfigurations': ?switch (volumeConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            SAPDiskConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      volumeConfigurations: pulumi.decodeOptional(
        map['volumeConfigurations'],
        (value) =>
            pulumi.decodeObjectMap(value, SAPDiskConfigurationResponse.fromMap),
      ),
    );
  }
}
