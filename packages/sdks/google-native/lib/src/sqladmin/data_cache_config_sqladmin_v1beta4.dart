// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data cache configurations.
class const DataCacheConfigSqladminV1beta4({
  /// Whether data cache is enabled for the instance.
  final pulumi.Input<bool?>? dataCacheEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataCacheEnabled': ?dataCacheEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCacheEnabled: pulumi.decodeOptionalInput(
        map['dataCacheEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
