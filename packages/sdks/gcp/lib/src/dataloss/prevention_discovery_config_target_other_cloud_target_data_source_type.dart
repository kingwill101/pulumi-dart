// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetOtherCloudTargetDataSourceType({
  /// (Optional)
  final pulumi.Input<String?>? dataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataSource': ?dataSource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
    );
  }
}
