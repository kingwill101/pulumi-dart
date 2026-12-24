// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data cache is an optional feature available for Cloud SQL for MySQL Enterprise Plus edition only. For more information on data cache, see [Data cache overview](https://cloud.google.com/sql/help/mysql-data-cache) in Cloud SQL documentation.
class const DataCacheConfigResponse({
  /// Optional. Whether data cache is enabled for the instance.
  required final pulumi.Input<bool> dataCacheEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataCacheEnabled': dataCacheEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCacheEnabled: pulumi.decodeInput(
        map['dataCacheEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
