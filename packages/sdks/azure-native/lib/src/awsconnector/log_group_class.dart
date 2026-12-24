import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the log group class for this log group. There are two classes:  +  The ``Standard`` log class supports all CWL features.  +  The ``Infrequent Access`` log class supports a subset of CWL features and incurs lower costs.   For details about the features supported by each class, see [Log classes](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch_Logs_Log_Classes.html)
enum LogGroupClass(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  iNFREQUENTACCESS("INFREQUENT_ACCESS"),
  sTANDARD("STANDARD");

  static LogGroupClass fromValue(String value) => switch (value) {
    "INFREQUENT_ACCESS" => .iNFREQUENTACCESS,
    "STANDARD" => .sTANDARD,
    _ => throw ArgumentError('Unknown LogGroupClass value: $value'),
  };
}
