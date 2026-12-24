// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNodeDeviceInfoCapability({
  /// MAC address or device address.
  required final pulumi.Input<String> address,

  /// Block device path (e.g., `/dev/sda`).
  required final pulumi.Input<String> block,

  /// PCI/USB bus number.
  required final pulumi.Input<double> bus,

  /// PCI class code (e.g., `0x030000` for VGA).
  required final pulumi.Input<String> class_,

  /// USB device number.
  required final pulumi.Input<double> deviceNumber,

  /// PCI domain number.
  required final pulumi.Input<double> domain,

  /// Drive type (e.g., `disk`, `cdrom`).
  required final pulumi.Input<String> driveType,

  /// PCI function number.
  required final pulumi.Input<double> function,

  /// SCSI host number.
  required final pulumi.Input<double> host,

  /// Network interface name (e.g., `eth0`).
  required final pulumi.Input<String> interface,

  /// IOMMU group number (for PCI passthrough).
  required final pulumi.Input<double> iommuGroup,

  /// Network link speed.
  required final pulumi.Input<String> linkSpeed,

  /// Network link state (e.g., `up`, `down`).
  required final pulumi.Input<String> linkState,

  /// Logical block size in bytes.
  required final pulumi.Input<double> logicalBlockSize,

  /// SCSI LUN (Logical Unit Number).
  required final pulumi.Input<double> lun,

  /// Device model name.
  required final pulumi.Input<String> model,

  /// Number of blocks.
  required final pulumi.Input<double> numBlocks,

  /// Product ID (vendor-specific identifier).
  required final pulumi.Input<String> productId,

  /// Product name or description.
  required final pulumi.Input<String> productName,

  /// SCSI device type.
  required final pulumi.Input<String> scsiType,

  /// Device serial number.
  required final pulumi.Input<String> serial,

  /// Storage capacity in bytes.
  required final pulumi.Input<double> size,

  /// PCI slot number.
  required final pulumi.Input<double> slot,

  /// SCSI target number.
  required final pulumi.Input<double> target,

  /// Capability type (e.g., `pci`, `usb_device`, `net`, `storage`).
  required final pulumi.Input<String> type,

  /// Vendor ID.
  required final pulumi.Input<String> vendorId,

  /// Vendor name.
  required final pulumi.Input<String> vendorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'block': block,
      'bus': bus,
      'class': class_,
      'deviceNumber': deviceNumber,
      'domain': domain,
      'driveType': driveType,
      'function': function,
      'host': host,
      'interface': interface,
      'iommuGroup': iommuGroup,
      'linkSpeed': linkSpeed,
      'linkState': linkState,
      'logicalBlockSize': logicalBlockSize,
      'lun': lun,
      'model': model,
      'numBlocks': numBlocks,
      'productId': productId,
      'productName': productName,
      'scsiType': scsiType,
      'serial': serial,
      'size': size,
      'slot': slot,
      'target': target,
      'type': type,
      'vendorId': vendorId,
      'vendorName': vendorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      block: pulumi.decodeInput(map['block'], pulumi.decodeString),
      bus: pulumi.decodeInput(map['bus'], pulumi.decodeNumber),
      class_: pulumi.decodeInput(map['class'], pulumi.decodeString),
      deviceNumber: pulumi.decodeInput(
        map['deviceNumber'],
        pulumi.decodeNumber,
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeNumber),
      driveType: pulumi.decodeInput(map['driveType'], pulumi.decodeString),
      function: pulumi.decodeInput(map['function'], pulumi.decodeNumber),
      host: pulumi.decodeInput(map['host'], pulumi.decodeNumber),
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
      iommuGroup: pulumi.decodeInput(map['iommuGroup'], pulumi.decodeNumber),
      linkSpeed: pulumi.decodeInput(map['linkSpeed'], pulumi.decodeString),
      linkState: pulumi.decodeInput(map['linkState'], pulumi.decodeString),
      logicalBlockSize: pulumi.decodeInput(
        map['logicalBlockSize'],
        pulumi.decodeNumber,
      ),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeNumber),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      numBlocks: pulumi.decodeInput(map['numBlocks'], pulumi.decodeNumber),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      productName: pulumi.decodeInput(map['productName'], pulumi.decodeString),
      scsiType: pulumi.decodeInput(map['scsiType'], pulumi.decodeString),
      serial: pulumi.decodeInput(map['serial'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeNumber),
      target: pulumi.decodeInput(map['target'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vendorId: pulumi.decodeInput(map['vendorId'], pulumi.decodeString),
      vendorName: pulumi.decodeInput(map['vendorName'], pulumi.decodeString),
    );
  }
}
