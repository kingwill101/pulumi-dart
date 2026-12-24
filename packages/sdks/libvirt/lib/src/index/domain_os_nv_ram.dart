// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source.dart';

class const DomainOsNvRam({
  /// Sets the format type of the NVRAM storage.
  final pulumi.Input<String?>? format,

  /// Specifies the non-volatile RAM configuration for the domain's NVRAM.
  required final pulumi.Input<String> nvRam,

  /// Specifies the source of the backing store, determining its origin and how it is accessed.
  final pulumi.Input<DomainOsNvRamSource?>? source,

  /// Defines the template configuration for the NVRAM.
  final pulumi.Input<String?>? template,

  /// Specifies the format of the template for the NVRAM.
  final pulumi.Input<String?>? templateFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': ?format,
      'nvRam': nvRam,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'template': ?template,
      'templateFormat': ?templateFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      nvRam: pulumi.decodeInput(map['nvRam'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainOsNvRamSource.fromMap,
      ),
      template: pulumi.decodeOptionalInput(
        map['template'],
        pulumi.decodeString,
      ),
      templateFormat: pulumi.decodeOptionalInput(
        map['templateFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
