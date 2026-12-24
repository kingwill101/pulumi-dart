// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_block.dart';
import 'domain_os_nv_ram_source_cookies.dart';
import 'domain_os_nv_ram_source_ctl.dart';
import 'domain_os_nv_ram_source_data_store.dart';
import 'domain_os_nv_ram_source_dir.dart';
import 'domain_os_nv_ram_source_encryption.dart';
import 'domain_os_nv_ram_source_file.dart';
import 'domain_os_nv_ram_source_network.dart';
import 'domain_os_nv_ram_source_readahead.dart';
import 'domain_os_nv_ram_source_reservations.dart';
import 'domain_os_nv_ram_source_slices.dart';
import 'domain_os_nv_ram_source_ssl.dart';
import 'domain_os_nv_ram_source_timeout.dart';
import 'domain_os_nv_ram_source_vhost_user.dart';
import 'domain_os_nv_ram_source_vhost_vdpa.dart';
import 'domain_os_nv_ram_source_volume.dart';

class const DomainOsNvRamSource({
  /// Configures the source block for the backing store, indicating its role within the mirroring setup.
  final pulumi.Input<DomainOsNvRamSourceBlock?>? block,

  /// Configures settings related to cookie management for the backing store source.
  final pulumi.Input<DomainOsNvRamSourceCookies?>? cookies,
  final pulumi.Input<DomainOsNvRamSourceCtl?>? ctl,

  /// Configures the data store for the backing store, specifying the storage location.
  final pulumi.Input<DomainOsNvRamSourceDataStore?>? dataStore,

  /// Configures the directory for the backing store source, indicating its physical location.
  final pulumi.Input<DomainOsNvRamSourceDir?>? dir,

  /// Configures encryption settings for the disk, enhancing data security.
  final pulumi.Input<DomainOsNvRamSourceEncryption?>? encryption,

  /// Configures file-specific settings for the backing store source, managing its file access.
  final pulumi.Input<DomainOsNvRamSourceFile?>? file,

  /// Configures the index for the backing store source configuration, indicating its order.
  final pulumi.Input<double?>? index,

  /// Configures network-specific settings for the backing store source, facilitating network access.
  final pulumi.Input<DomainOsNvRamSourceNetwork?>? network,

  /// Configures NVMe settings for accessing network storage, enabling optimized performance.
  final pulumi.Input<Map<String, dynamic>?>? nvme,

  /// Sets the readahead configuration, optimizing I/O performance for network block devices.
  final pulumi.Input<DomainOsNvRamSourceReadahead?>? readahead,

  /// Defines reservations settings for network storage sources, enabling resource management.
  final pulumi.Input<DomainOsNvRamSourceReservations?>? reservations,

  /// Configures slices for the mirror source device.
  final pulumi.Input<DomainOsNvRamSourceSlices?>? slices,

  /// Configures SSL settings for the backing store source in disk mirroring.
  final pulumi.Input<DomainOsNvRamSourceSsl?>? ssl,

  /// Sets the startup policy for the backing store source in disk mirroring.
  final pulumi.Input<String?>? startupPolicy,

  /// Configures the timeout settings for the backing store source in disk mirroring.
  final pulumi.Input<DomainOsNvRamSourceTimeout?>? timeout,

  /// Configures VHostUser settings for the backing store source in disk mirroring.
  final pulumi.Input<DomainOsNvRamSourceVhostUser?>? vhostUser,

  /// Configures the VHostVDPA settings for the source backing store.
  final pulumi.Input<DomainOsNvRamSourceVhostVdpa?>? vhostVdpa,

  /// Configures the source volume settings for the mirror backing store.
  final pulumi.Input<DomainOsNvRamSourceVolume?>? volume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'block':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceBlock,
            Map<String, dynamic>
          >(block, (value) => value.toMap()),
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceCookies,
            Map<String, dynamic>
          >(cookies, (value) => value.toMap()),
      'ctl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceCtl,
            Map<String, dynamic>
          >(ctl, (value) => value.toMap()),
      'dataStore':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceDataStore,
            Map<String, dynamic>
          >(dataStore, (value) => value.toMap()),
      'dir':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceDir,
            Map<String, dynamic>
          >(dir, (value) => value.toMap()),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'index': ?index,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'nvme': ?nvme,
      'readahead':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReadahead,
            Map<String, dynamic>
          >(readahead, (value) => value.toMap()),
      'reservations':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservations,
            Map<String, dynamic>
          >(reservations, (value) => value.toMap()),
      'slices':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceSlices,
            Map<String, dynamic>
          >(slices, (value) => value.toMap()),
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'startupPolicy': ?startupPolicy,
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
      'vhostUser':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUser,
            Map<String, dynamic>
          >(vhostUser, (value) => value.toMap()),
      'vhostVdpa':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostVdpa,
            Map<String, dynamic>
          >(vhostVdpa, (value) => value.toMap()),
      'volume':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVolume,
            Map<String, dynamic>
          >(volume, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      block: pulumi.decodeOptionalObjectInput(
        map['block'],
        DomainOsNvRamSourceBlock.fromMap,
      ),
      cookies: pulumi.decodeOptionalObjectInput(
        map['cookies'],
        DomainOsNvRamSourceCookies.fromMap,
      ),
      ctl: pulumi.decodeOptionalObjectInput(
        map['ctl'],
        DomainOsNvRamSourceCtl.fromMap,
      ),
      dataStore: pulumi.decodeOptionalObjectInput(
        map['dataStore'],
        DomainOsNvRamSourceDataStore.fromMap,
      ),
      dir: pulumi.decodeOptionalObjectInput(
        map['dir'],
        DomainOsNvRamSourceDir.fromMap,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        DomainOsNvRamSourceEncryption.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainOsNvRamSourceFile.fromMap,
      ),
      index: pulumi.decodeOptionalInput(map['index'], pulumi.decodeNumber),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        DomainOsNvRamSourceNetwork.fromMap,
      ),
      nvme: pulumi.decodeOptionalInput(
        map['nvme'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      readahead: pulumi.decodeOptionalObjectInput(
        map['readahead'],
        DomainOsNvRamSourceReadahead.fromMap,
      ),
      reservations: pulumi.decodeOptionalObjectInput(
        map['reservations'],
        DomainOsNvRamSourceReservations.fromMap,
      ),
      slices: pulumi.decodeOptionalObjectInput(
        map['slices'],
        DomainOsNvRamSourceSlices.fromMap,
      ),
      ssl: pulumi.decodeOptionalObjectInput(
        map['ssl'],
        DomainOsNvRamSourceSsl.fromMap,
      ),
      startupPolicy: pulumi.decodeOptionalInput(
        map['startupPolicy'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        DomainOsNvRamSourceTimeout.fromMap,
      ),
      vhostUser: pulumi.decodeOptionalObjectInput(
        map['vhostUser'],
        DomainOsNvRamSourceVhostUser.fromMap,
      ),
      vhostVdpa: pulumi.decodeOptionalObjectInput(
        map['vhostVdpa'],
        DomainOsNvRamSourceVhostVdpa.fromMap,
      ),
      volume: pulumi.decodeOptionalObjectInput(
        map['volume'],
        DomainOsNvRamSourceVolume.fromMap,
      ),
    );
  }
}
