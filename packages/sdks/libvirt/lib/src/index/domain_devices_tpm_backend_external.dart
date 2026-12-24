// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_tpm_backend_external_source.dart';

class const DomainDevicesTpmBackendExternal({
  /// Specifies the source configuration for the external TPM backend.
  final pulumi.Input<DomainDevicesTpmBackendExternalSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmBackendExternalSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesTpmBackendExternalSource.fromMap,
      ),
    );
  }
}
