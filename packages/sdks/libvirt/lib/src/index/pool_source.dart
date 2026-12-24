// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_source_adapter.dart';
import 'pool_source_auth.dart';
import 'pool_source_device.dart';
import 'pool_source_dir.dart';
import 'pool_source_format.dart';
import 'pool_source_host.dart';
import 'pool_source_initiator.dart';
import 'pool_source_product.dart';
import 'pool_source_protocol.dart';
import 'pool_source_vendor.dart';

class const PoolSource({
  /// Configures the details of the adapter used for connecting to the storage source.
  final pulumi.Input<PoolSourceAdapter?>? adapter,

  /// Specifies the authentication method used when connecting to the storage source.
  final pulumi.Input<PoolSourceAuth?>? auth,

  /// Specifies the device to be used as the source for the storage pool.
  final pulumi.Input<List<PoolSourceDevice>?>? devices,

  /// Indicates the directory used as a source for the storage pool.
  final pulumi.Input<PoolSourceDir?>? dir,

  /// Sets the format of the storage source being used, affecting how data is stored and accessed.
  final pulumi.Input<PoolSourceFormat?>? format,

  /// Specifies the host details for connecting to the storage source.
  final pulumi.Input<List<PoolSourceHost>?>? hosts,

  /// Defines the iSCSI initiator settings associated with the storage source.
  final pulumi.Input<PoolSourceInitiator?>? initiator,

  /// Specifies the name of the source for the storage pool.
  final pulumi.Input<String?>? name,

  /// Identifies the product details associated with the storage source.
  final pulumi.Input<PoolSourceProduct?>? product,

  /// Sets the protocol used to connect to the storage source.
  final pulumi.Input<PoolSourceProtocol?>? protocol,

  /// Specifies the vendor information for the storage source being used.
  final pulumi.Input<PoolSourceVendor?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapter':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceAdapter,
            Map<String, dynamic>
          >(adapter, (value) => value.toMap()),
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolSourceDevice>,
            List<Map<String, dynamic>>
          >(
            devices,
            (value) =>
                pulumi.Input.encodeList<PoolSourceDevice, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'dir':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceDir,
            Map<String, dynamic>
          >(dir, (value) => value.toMap()),
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolSourceHost>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<PoolSourceHost, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'initiator':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceInitiator,
            Map<String, dynamic>
          >(initiator, (value) => value.toMap()),
      'name': ?name,
      'product':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceProduct,
            Map<String, dynamic>
          >(product, (value) => value.toMap()),
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceProtocol,
            Map<String, dynamic>
          >(protocol, (value) => value.toMap()),
      'vendor':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceVendor,
            Map<String, dynamic>
          >(vendor, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapter: pulumi.decodeOptionalObjectInput(
        map['adapter'],
        PoolSourceAdapter.fromMap,
      ),
      auth: pulumi.decodeOptionalObjectInput(
        map['auth'],
        PoolSourceAuth.fromMap,
      ),
      devices: pulumi.decodeOptionalInput(
        map['devices'],
        (value) => pulumi.decodeObjectList(value, PoolSourceDevice.fromMap),
      ),
      dir: pulumi.decodeOptionalObjectInput(map['dir'], PoolSourceDir.fromMap),
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        PoolSourceFormat.fromMap,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(value, PoolSourceHost.fromMap),
      ),
      initiator: pulumi.decodeOptionalObjectInput(
        map['initiator'],
        PoolSourceInitiator.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeOptionalObjectInput(
        map['product'],
        PoolSourceProduct.fromMap,
      ),
      protocol: pulumi.decodeOptionalObjectInput(
        map['protocol'],
        PoolSourceProtocol.fromMap,
      ),
      vendor: pulumi.decodeOptionalObjectInput(
        map['vendor'],
        PoolSourceVendor.fromMap,
      ),
    );
  }
}
