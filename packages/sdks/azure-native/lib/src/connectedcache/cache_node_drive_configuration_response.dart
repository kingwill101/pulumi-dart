// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Drive configuration for cache node
class const CacheNodeDriveConfigurationResponse({
  /// corresponding nginx cache number. Valid cache numbers are 1 - 20
  final pulumi.Input<int?>? cacheNumber,

  /// full binding for corresponding nginx cache drive
  final pulumi.Input<String?>? nginxMapping,

  /// physical path location of the folder used for caching content
  final pulumi.Input<String?>? physicalPath,

  /// physical size of the drive used for caching content
  final pulumi.Input<int?>? sizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNumber': ?cacheNumber,
      'nginxMapping': ?nginxMapping,
      'physicalPath': ?physicalPath,
      'sizeInGb': ?sizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNumber: pulumi.decodeOptionalInput(
        map['cacheNumber'],
        pulumi.decodeInt,
      ),
      nginxMapping: pulumi.decodeOptionalInput(
        map['nginxMapping'],
        pulumi.decodeString,
      ),
      physicalPath: pulumi.decodeOptionalInput(
        map['physicalPath'],
        pulumi.decodeString,
      ),
      sizeInGb: pulumi.decodeOptionalInput(map['sizeInGb'], pulumi.decodeInt),
    );
  }
}
