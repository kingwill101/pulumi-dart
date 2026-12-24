// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceFeatureStore({
  /// The version of Spark runtime.
  final pulumi.Input<String?>? computerSparkRuntimeVersion,

  /// The name of offline store connection.
  final pulumi.Input<String?>? offlineConnectionName,

  /// The name of online store connection.
  ///
  /// &gt; **Note:** `featureStore` must be set when`kind` is `FeatureStore`
  final pulumi.Input<String?>? onlineConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computerSparkRuntimeVersion': ?computerSparkRuntimeVersion,
      'offlineConnectionName': ?offlineConnectionName,
      'onlineConnectionName': ?onlineConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computerSparkRuntimeVersion: pulumi.decodeOptionalInput(
        map['computerSparkRuntimeVersion'],
        pulumi.decodeString,
      ),
      offlineConnectionName: pulumi.decodeOptionalInput(
        map['offlineConnectionName'],
        pulumi.decodeString,
      ),
      onlineConnectionName: pulumi.decodeOptionalInput(
        map['onlineConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
