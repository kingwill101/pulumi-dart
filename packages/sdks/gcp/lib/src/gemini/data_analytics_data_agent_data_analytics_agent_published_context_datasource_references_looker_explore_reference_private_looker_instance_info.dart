// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReferencePrivateLookerInstanceInfo({
  /// Optional. The Looker instance ID.
  final pulumi.Input<String?>? lookerInstanceId,

  /// Optional. The service directory name of the Looker instance.
  final pulumi.Input<String?>? serviceDirectoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lookerInstanceId': ?lookerInstanceId,
      'serviceDirectoryName': ?serviceDirectoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lookerInstanceId: pulumi.decodeOptionalInput(
        map['lookerInstanceId'],
        pulumi.decodeString,
      ),
      serviceDirectoryName: pulumi.decodeOptionalInput(
        map['serviceDirectoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
