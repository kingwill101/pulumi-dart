// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_source_block.dart';
import 'domain_devices_disk_source_cookies.dart';
import 'domain_devices_disk_source_ctl.dart';
import 'domain_devices_disk_source_data_store.dart';
import 'domain_devices_disk_source_dir.dart';
import 'domain_devices_disk_source_encryption.dart';
import 'domain_devices_disk_source_file.dart';
import 'domain_devices_disk_source_network.dart';
import 'domain_devices_disk_source_readahead.dart';
import 'domain_devices_disk_source_reservations.dart';
import 'domain_devices_disk_source_slices.dart';
import 'domain_devices_disk_source_ssl.dart';
import 'domain_devices_disk_source_timeout.dart';
import 'domain_devices_disk_source_vhost_user.dart';
import 'domain_devices_disk_source_vhost_vdpa.dart';
import 'domain_devices_disk_source_volume.dart';

class const DomainDevicesDiskSource({
  /// Configures the source block for the backing store, indicating its role within the mirroring setup.
  final pulumi.Input<DomainDevicesDiskSourceBlock?>? block,

  /// Configures settings related to cookie management for the backing store source.
  final pulumi.Input<DomainDevicesDiskSourceCookies?>? cookies,
  final pulumi.Input<DomainDevicesDiskSourceCtl?>? ctl,

  /// Configures the data store for the backing store, specifying the storage location.
  final pulumi.Input<DomainDevicesDiskSourceDataStore?>? dataStore,

  /// Configures the directory for the backing store source, indicating its physical location.
  final pulumi.Input<DomainDevicesDiskSourceDir?>? dir,

  /// Configures encryption settings for the disk, enhancing data security.
  final pulumi.Input<DomainDevicesDiskSourceEncryption?>? encryption,

  /// Configures file-specific settings for the backing store source, managing its file access.
  final pulumi.Input<DomainDevicesDiskSourceFile?>? file,

  /// Configures the index for the backing store source configuration, indicating its order.
  final pulumi.Input<double?>? index,

  /// Configures network-specific settings for the backing store source, facilitating network access.
  final pulumi.Input<DomainDevicesDiskSourceNetwork?>? network,

  /// Configures NVMe settings for accessing network storage, enabling optimized performance.
  final pulumi.Input<Map<String, dynamic>?>? nvme,

  /// Sets the readahead configuration, optimizing I/O performance for network block devices.
  final pulumi.Input<DomainDevicesDiskSourceReadahead?>? readahead,

  /// Defines reservations settings for network storage sources, enabling resource management.
  final pulumi.Input<DomainDevicesDiskSourceReservations?>? reservations,

  /// Configures slices for the mirror source device.
  final pulumi.Input<DomainDevicesDiskSourceSlices?>? slices,

  /// Configures SSL settings for the backing store source in disk mirroring.
  final pulumi.Input<DomainDevicesDiskSourceSsl?>? ssl,

  /// Sets the startup policy for the backing store source in disk mirroring.
  final pulumi.Input<String?>? startupPolicy,

  /// Configures the timeout settings for the backing store source in disk mirroring.
  final pulumi.Input<DomainDevicesDiskSourceTimeout?>? timeout,

  /// Configures VHostUser settings for the backing store source in disk mirroring.
  final pulumi.Input<DomainDevicesDiskSourceVhostUser?>? vhostUser,

  /// Configures the VHostVDPA settings for the source backing store.
  final pulumi.Input<DomainDevicesDiskSourceVhostVdpa?>? vhostVdpa,

  /// Configures the source volume settings for the mirror backing store.
  final pulumi.Input<DomainDevicesDiskSourceVolume?>? volume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'block':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceBlock,
            Map<String, dynamic>
          >(block, (value) => value.toMap()),
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceCookies,
            Map<String, dynamic>
          >(cookies, (value) => value.toMap()),
      'ctl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceCtl,
            Map<String, dynamic>
          >(ctl, (value) => value.toMap()),
      'dataStore':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceDataStore,
            Map<String, dynamic>
          >(dataStore, (value) => value.toMap()),
      'dir':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceDir,
            Map<String, dynamic>
          >(dir, (value) => value.toMap()),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'index': ?index,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'nvme': ?nvme,
      'readahead':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceReadahead,
            Map<String, dynamic>
          >(readahead, (value) => value.toMap()),
      'reservations':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceReservations,
            Map<String, dynamic>
          >(reservations, (value) => value.toMap()),
      'slices':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceSlices,
            Map<String, dynamic>
          >(slices, (value) => value.toMap()),
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'startupPolicy': ?startupPolicy,
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
      'vhostUser':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceVhostUser,
            Map<String, dynamic>
          >(vhostUser, (value) => value.toMap()),
      'vhostVdpa':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceVhostVdpa,
            Map<String, dynamic>
          >(vhostVdpa, (value) => value.toMap()),
      'volume':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceVolume,
            Map<String, dynamic>
          >(volume, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      block: pulumi.decodeOptionalObjectInput(
        map['block'],
        DomainDevicesDiskSourceBlock.fromMap,
      ),
      cookies: pulumi.decodeOptionalObjectInput(
        map['cookies'],
        DomainDevicesDiskSourceCookies.fromMap,
      ),
      ctl: pulumi.decodeOptionalObjectInput(
        map['ctl'],
        DomainDevicesDiskSourceCtl.fromMap,
      ),
      dataStore: pulumi.decodeOptionalObjectInput(
        map['dataStore'],
        DomainDevicesDiskSourceDataStore.fromMap,
      ),
      dir: pulumi.decodeOptionalObjectInput(
        map['dir'],
        DomainDevicesDiskSourceDir.fromMap,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        DomainDevicesDiskSourceEncryption.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesDiskSourceFile.fromMap,
      ),
      index: pulumi.decodeOptionalInput(map['index'], pulumi.decodeNumber),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        DomainDevicesDiskSourceNetwork.fromMap,
      ),
      nvme: pulumi.decodeOptionalInput(
        map['nvme'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      readahead: pulumi.decodeOptionalObjectInput(
        map['readahead'],
        DomainDevicesDiskSourceReadahead.fromMap,
      ),
      reservations: pulumi.decodeOptionalObjectInput(
        map['reservations'],
        DomainDevicesDiskSourceReservations.fromMap,
      ),
      slices: pulumi.decodeOptionalObjectInput(
        map['slices'],
        DomainDevicesDiskSourceSlices.fromMap,
      ),
      ssl: pulumi.decodeOptionalObjectInput(
        map['ssl'],
        DomainDevicesDiskSourceSsl.fromMap,
      ),
      startupPolicy: pulumi.decodeOptionalInput(
        map['startupPolicy'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        DomainDevicesDiskSourceTimeout.fromMap,
      ),
      vhostUser: pulumi.decodeOptionalObjectInput(
        map['vhostUser'],
        DomainDevicesDiskSourceVhostUser.fromMap,
      ),
      vhostVdpa: pulumi.decodeOptionalObjectInput(
        map['vhostVdpa'],
        DomainDevicesDiskSourceVhostVdpa.fromMap,
      ),
      volume: pulumi.decodeOptionalObjectInput(
        map['volume'],
        DomainDevicesDiskSourceVolume.fromMap,
      ),
    );
  }
}
