// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_qemu_capabilities_add.dart';
import 'domain_qemu_capabilities_del.dart';

class const DomainQemuCapabilities({
  /// Lists QEMU capabilities to add explicitly for this domain.
  final pulumi.Input<List<DomainQemuCapabilitiesAdd>?>? adds,

  /// Lists QEMU capabilities to remove explicitly for this domain.
  final pulumi.Input<List<DomainQemuCapabilitiesDel>?>? dels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adds':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainQemuCapabilitiesAdd>,
            List<Map<String, dynamic>>
          >(
            adds,
            (value) =>
                pulumi.Input.encodeList<
                  DomainQemuCapabilitiesAdd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainQemuCapabilitiesDel>,
            List<Map<String, dynamic>>
          >(
            dels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainQemuCapabilitiesDel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adds: pulumi.decodeOptionalInput(
        map['adds'],
        (value) =>
            pulumi.decodeObjectList(value, DomainQemuCapabilitiesAdd.fromMap),
      ),
      dels: pulumi.decodeOptionalInput(
        map['dels'],
        (value) =>
            pulumi.decodeObjectList(value, DomainQemuCapabilitiesDel.fromMap),
      ),
    );
  }
}
