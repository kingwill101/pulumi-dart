// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMetastoreServiceTelemetryConfig({
  /// The output format of the Dataproc Metastore service's logs. Default value: "JSON" Possible values: ["LEGACY", "JSON"]
  required final pulumi.Input<String> logFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logFormat': logFormat};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logFormat: pulumi.decodeInput(map['logFormat'], pulumi.decodeString),
    );
  }
}
