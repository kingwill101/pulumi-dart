// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Profile properties of a server
class Storage {
  /// Enable Storage Auto Grow or not.
  final pulumi.Input<dynamic>? autoGrow;

  /// Enable IO Auto Scaling or not.
  final pulumi.Input<dynamic>? autoIoScaling;

  /// Storage IOPS for a server.
  final pulumi.Input<int?>? iops;

  /// Enable Log On Disk or not.
  final pulumi.Input<dynamic>? logOnDisk;

  /// The redundant type of the server storage. The parameter is used for server creation.
  final pulumi.Input<dynamic>? storageRedundancy;

  /// Max storage size allowed for a server.
  final pulumi.Input<int?>? storageSizeGB;

  /// Creates a new [Storage].
  /// [autoGrow] Enable Storage Auto Grow or not.
  /// [autoIoScaling] Enable IO Auto Scaling or not.
  /// [iops] Storage IOPS for a server.
  /// [logOnDisk] Enable Log On Disk or not.
  /// [storageRedundancy] The redundant type of the server storage. The parameter is used for server creation.
  /// [storageSizeGB] Max storage size allowed for a server.
  new({
    pulumi.Input<dynamic>? autoGrow,
    pulumi.Input<dynamic>? autoIoScaling,
    this.iops,
    pulumi.Input<dynamic>? logOnDisk,
    pulumi.Input<dynamic>? storageRedundancy,
    this.storageSizeGB,
  }) : autoGrow = autoGrow ?? pulumi.Input.fromValue('Disabled'),
       autoIoScaling = autoIoScaling ?? pulumi.Input.fromValue('Enabled'),
       logOnDisk = logOnDisk ?? pulumi.Input.fromValue('Disabled'),
       storageRedundancy =
           storageRedundancy ?? pulumi.Input.fromValue('LocalRedundancy');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoGrow': ?autoGrow,
      'autoIoScaling': ?autoIoScaling,
      'iops': ?iops,
      'logOnDisk': ?logOnDisk,
      'storageRedundancy': ?storageRedundancy,
      'storageSizeGB': ?storageSizeGB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoGrow: pulumi.decodeOptionalInput(map['autoGrow'], (value) => value),
      autoIoScaling: pulumi.decodeOptionalInput(
        map['autoIoScaling'],
        (value) => value,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      logOnDisk: pulumi.decodeOptionalInput(map['logOnDisk'], (value) => value),
      storageRedundancy: pulumi.decodeOptionalInput(
        map['storageRedundancy'],
        (value) => value,
      ),
      storageSizeGB: pulumi.decodeOptionalInput(
        map['storageSizeGB'],
        pulumi.decodeInt,
      ),
    );
  }
}
