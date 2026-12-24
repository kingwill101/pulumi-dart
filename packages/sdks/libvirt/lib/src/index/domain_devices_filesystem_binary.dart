// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_filesystem_binary_cache.dart';
import 'domain_devices_filesystem_binary_lock.dart';
import 'domain_devices_filesystem_binary_open_files.dart';
import 'domain_devices_filesystem_binary_sandbox.dart';
import 'domain_devices_filesystem_binary_thread_pool.dart';

class const DomainDevicesFilesystemBinary({
  /// Manages cache settings for the binary filesystem device.
  final pulumi.Input<DomainDevicesFilesystemBinaryCache?>? cache,

  /// Specifies the locking behavior for the binary filesystem device.
  final pulumi.Input<DomainDevicesFilesystemBinaryLock?>? lock,

  /// Sets the maximum number of open files for the binary filesystem.
  final pulumi.Input<DomainDevicesFilesystemBinaryOpenFiles?>? openFiles,

  /// Specifies the file path for the binary filesystem.
  final pulumi.Input<String?>? path,

  /// Controls whether the binary filesystem operates in sandbox mode.
  final pulumi.Input<DomainDevicesFilesystemBinarySandbox?>? sandbox,

  /// Configures the usage of a thread pool for handling operations in the binary filesystem.
  final pulumi.Input<DomainDevicesFilesystemBinaryThreadPool?>? threadPool,

  /// Configures extended attributes for the binary filesystem.
  final pulumi.Input<String?>? xattr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemBinaryCache,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'lock':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemBinaryLock,
            Map<String, dynamic>
          >(lock, (value) => value.toMap()),
      'openFiles':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemBinaryOpenFiles,
            Map<String, dynamic>
          >(openFiles, (value) => value.toMap()),
      'path': ?path,
      'sandbox':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemBinarySandbox,
            Map<String, dynamic>
          >(sandbox, (value) => value.toMap()),
      'threadPool':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesFilesystemBinaryThreadPool,
            Map<String, dynamic>
          >(threadPool, (value) => value.toMap()),
      'xattr': ?xattr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        DomainDevicesFilesystemBinaryCache.fromMap,
      ),
      lock: pulumi.decodeOptionalObjectInput(
        map['lock'],
        DomainDevicesFilesystemBinaryLock.fromMap,
      ),
      openFiles: pulumi.decodeOptionalObjectInput(
        map['openFiles'],
        DomainDevicesFilesystemBinaryOpenFiles.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      sandbox: pulumi.decodeOptionalObjectInput(
        map['sandbox'],
        DomainDevicesFilesystemBinarySandbox.fromMap,
      ),
      threadPool: pulumi.decodeOptionalObjectInput(
        map['threadPool'],
        DomainDevicesFilesystemBinaryThreadPool.fromMap,
      ),
      xattr: pulumi.decodeOptionalInput(map['xattr'], pulumi.decodeString),
    );
  }
}
