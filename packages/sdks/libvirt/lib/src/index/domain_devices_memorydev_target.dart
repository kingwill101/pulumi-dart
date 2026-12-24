// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_memorydev_target_address.dart';
import 'domain_devices_memorydev_target_label.dart';

class const DomainDevicesMemorydevTarget({
  /// Sets the address attribute for the target of the memory device.
  final pulumi.Input<DomainDevicesMemorydevTargetAddress?>? address,

  /// Defines the block attribute for the target of the memory device, related to its configuration.
  final pulumi.Input<double?>? block,

  /// Sets the unit for target.block (for example, "MiB" or "GiB"), encoded via the block attribute; the value is user‑provided but must be a valid libvirt size unit.
  ///
  /// See: &lt;https://libvirt.org/formatdomain.html#memory-devices&gt;
  final pulumi.Input<String?>? blockUnit,

  /// Configures whether dynamic memory slots are enabled for the memory device.
  final pulumi.Input<String?>? dynamicMemslots,

  /// Sets the label for the memory device, which may be a human-readable identifier.
  final pulumi.Input<DomainDevicesMemorydevTargetLabel?>? label,

  /// Indicates the node on which the memory device is allocated.
  final pulumi.Input<double?>? node,

  /// Controls whether the memory device is configured as read-only.
  final pulumi.Input<bool?>? readOnly,

  /// Sets the amount of memory requested for the device during allocation.
  final pulumi.Input<double?>? requested,

  /// Specifies the unit of measurement for the requested memory amount.
  final pulumi.Input<String?>? requestedUnit,

  /// Configures the size of the memory device to be allocated at boot time.
  final pulumi.Input<double?>? size,

  /// Indicates the unit of measurement for the size of the memory device.
  final pulumi.Input<String?>? sizeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemorydevTargetAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'block': ?block,
      'blockUnit': ?blockUnit,
      'dynamicMemslots': ?dynamicMemslots,
      'label':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesMemorydevTargetLabel,
            Map<String, dynamic>
          >(label, (value) => value.toMap()),
      'node': ?node,
      'readOnly': ?readOnly,
      'requested': ?requested,
      'requestedUnit': ?requestedUnit,
      'size': ?size,
      'sizeUnit': ?sizeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        DomainDevicesMemorydevTargetAddress.fromMap,
      ),
      block: pulumi.decodeOptionalInput(map['block'], pulumi.decodeNumber),
      blockUnit: pulumi.decodeOptionalInput(
        map['blockUnit'],
        pulumi.decodeString,
      ),
      dynamicMemslots: pulumi.decodeOptionalInput(
        map['dynamicMemslots'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalObjectInput(
        map['label'],
        DomainDevicesMemorydevTargetLabel.fromMap,
      ),
      node: pulumi.decodeOptionalInput(map['node'], pulumi.decodeNumber),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      requested: pulumi.decodeOptionalInput(
        map['requested'],
        pulumi.decodeNumber,
      ),
      requestedUnit: pulumi.decodeOptionalInput(
        map['requestedUnit'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      sizeUnit: pulumi.decodeOptionalInput(
        map['sizeUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
