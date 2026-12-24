// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceParametersAwsIotAnalytics({
  /// Name of the data set to which to connect.
  required final pulumi.Input<String> dataSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataSetName': dataSetName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSetName: pulumi.decodeInput(map['dataSetName'], pulumi.decodeString),
    );
  }
}
