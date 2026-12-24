// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_block.dart';
import 'domain_devices_disk_mirror_backing_store_source_cookies.dart';
import 'domain_devices_disk_mirror_backing_store_source_ctl.dart';
import 'domain_devices_disk_mirror_backing_store_source_data_store.dart';
import 'domain_devices_disk_mirror_backing_store_source_dir.dart';
import 'domain_devices_disk_mirror_backing_store_source_encryption.dart';
import 'domain_devices_disk_mirror_backing_store_source_file.dart';
import 'domain_devices_disk_mirror_backing_store_source_network.dart';
import 'domain_devices_disk_mirror_backing_store_source_readahead.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations.dart';
import 'domain_devices_disk_mirror_backing_store_source_slices.dart';
import 'domain_devices_disk_mirror_backing_store_source_ssl.dart';
import 'domain_devices_disk_mirror_backing_store_source_timeout.dart';
import 'domain_devices_disk_mirror_backing_store_source_vhost_user.dart';
import 'domain_devices_disk_mirror_backing_store_source_vhost_vdpa.dart';
import 'domain_devices_disk_mirror_backing_store_source_volume.dart';

class const DomainDevicesDiskMirrorBackingStoreSource({
  /// Configures the source block for the backing store, indicating its role within the mirroring setup.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceBlock?>? block,

  /// Configures settings related to cookie management for the backing store source.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceCookies?>?
  cookies,
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceCtl?>? ctl,

  /// Configures the data store for the backing store, specifying the storage location.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceDataStore?>?
  dataStore,

  /// Configures the directory for the backing store source, indicating its physical location.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceDir?>? dir,

  /// Configures encryption settings for the disk, enhancing data security.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceEncryption?>?
  encryption,

  /// Configures file-specific settings for the backing store source, managing its file access.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceFile?>? file,

  /// Configures the index for the backing store source configuration, indicating its order.
  final pulumi.Input<double?>? index,

  /// Configures network-specific settings for the backing store source, facilitating network access.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceNetwork?>?
  network,

  /// Configures NVMe settings for accessing network storage, enabling optimized performance.
  final pulumi.Input<Map<String, dynamic>?>? nvme,

  /// Sets the readahead configuration, optimizing I/O performance for network block devices.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceReadahead?>?
  readahead,

  /// Defines reservations settings for network storage sources, enabling resource management.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceReservations?>?
  reservations,

  /// Configures slices for the mirror source device.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceSlices?>? slices,

  /// Configures SSL settings for the backing store source in disk mirroring.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceSsl?>? ssl,

  /// Sets the startup policy for the backing store source in disk mirroring.
  final pulumi.Input<String?>? startupPolicy,

  /// Configures the timeout settings for the backing store source in disk mirroring.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceTimeout?>?
  timeout,

  /// Configures VHostUser settings for the backing store source in disk mirroring.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceVhostUser?>?
  vhostUser,

  /// Configures the VHostVDPA settings for the source backing store.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceVhostVdpa?>?
  vhostVdpa,

  /// Configures the source volume settings for the mirror backing store.
  final pulumi.Input<DomainDevicesDiskMirrorBackingStoreSourceVolume?>? volume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'block':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceBlock,
            Map<String, dynamic>
          >(block, (value) => value.toMap()),
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceCookies,
            Map<String, dynamic>
          >(cookies, (value) => value.toMap()),
      'ctl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceCtl,
            Map<String, dynamic>
          >(ctl, (value) => value.toMap()),
      'dataStore':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceDataStore,
            Map<String, dynamic>
          >(dataStore, (value) => value.toMap()),
      'dir':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceDir,
            Map<String, dynamic>
          >(dir, (value) => value.toMap()),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'index': ?index,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'nvme': ?nvme,
      'readahead':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReadahead,
            Map<String, dynamic>
          >(readahead, (value) => value.toMap()),
      'reservations':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservations,
            Map<String, dynamic>
          >(reservations, (value) => value.toMap()),
      'slices':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceSlices,
            Map<String, dynamic>
          >(slices, (value) => value.toMap()),
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'startupPolicy': ?startupPolicy,
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
      'vhostUser':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceVhostUser,
            Map<String, dynamic>
          >(vhostUser, (value) => value.toMap()),
      'vhostVdpa':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceVhostVdpa,
            Map<String, dynamic>
          >(vhostVdpa, (value) => value.toMap()),
      'volume':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceVolume,
            Map<String, dynamic>
          >(volume, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      block: pulumi.decodeOptionalObjectInput(
        map['block'],
        DomainDevicesDiskMirrorBackingStoreSourceBlock.fromMap,
      ),
      cookies: pulumi.decodeOptionalObjectInput(
        map['cookies'],
        DomainDevicesDiskMirrorBackingStoreSourceCookies.fromMap,
      ),
      ctl: pulumi.decodeOptionalObjectInput(
        map['ctl'],
        DomainDevicesDiskMirrorBackingStoreSourceCtl.fromMap,
      ),
      dataStore: pulumi.decodeOptionalObjectInput(
        map['dataStore'],
        DomainDevicesDiskMirrorBackingStoreSourceDataStore.fromMap,
      ),
      dir: pulumi.decodeOptionalObjectInput(
        map['dir'],
        DomainDevicesDiskMirrorBackingStoreSourceDir.fromMap,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        DomainDevicesDiskMirrorBackingStoreSourceEncryption.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesDiskMirrorBackingStoreSourceFile.fromMap,
      ),
      index: pulumi.decodeOptionalInput(map['index'], pulumi.decodeNumber),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        DomainDevicesDiskMirrorBackingStoreSourceNetwork.fromMap,
      ),
      nvme: pulumi.decodeOptionalInput(
        map['nvme'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      readahead: pulumi.decodeOptionalObjectInput(
        map['readahead'],
        DomainDevicesDiskMirrorBackingStoreSourceReadahead.fromMap,
      ),
      reservations: pulumi.decodeOptionalObjectInput(
        map['reservations'],
        DomainDevicesDiskMirrorBackingStoreSourceReservations.fromMap,
      ),
      slices: pulumi.decodeOptionalObjectInput(
        map['slices'],
        DomainDevicesDiskMirrorBackingStoreSourceSlices.fromMap,
      ),
      ssl: pulumi.decodeOptionalObjectInput(
        map['ssl'],
        DomainDevicesDiskMirrorBackingStoreSourceSsl.fromMap,
      ),
      startupPolicy: pulumi.decodeOptionalInput(
        map['startupPolicy'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        DomainDevicesDiskMirrorBackingStoreSourceTimeout.fromMap,
      ),
      vhostUser: pulumi.decodeOptionalObjectInput(
        map['vhostUser'],
        DomainDevicesDiskMirrorBackingStoreSourceVhostUser.fromMap,
      ),
      vhostVdpa: pulumi.decodeOptionalObjectInput(
        map['vhostVdpa'],
        DomainDevicesDiskMirrorBackingStoreSourceVhostVdpa.fromMap,
      ),
      volume: pulumi.decodeOptionalObjectInput(
        map['volume'],
        DomainDevicesDiskMirrorBackingStoreSourceVolume.fromMap,
      ),
    );
  }
}
