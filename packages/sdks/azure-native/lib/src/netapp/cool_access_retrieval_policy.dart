import 'package:pulumi/pulumi.dart' as pulumi;

/// coolAccessRetrievalPolicy determines the data retrieval behavior from the cool tier to standard storage based on the read pattern for cool access enabled volumes. The possible values for this field are:
/// Default - Data will be pulled from cool tier to standard storage on random reads. This policy is the default.
/// OnRead - All client-driven data read is pulled from cool tier to standard storage on both sequential and random reads.
/// Never - No client-driven data is pulled from cool tier to standard storage.
enum CoolAccessRetrievalPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueOnRead("OnRead"),
  valueNever("Never");

  static CoolAccessRetrievalPolicy fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "OnRead" => .valueOnRead,
    "Never" => .valueNever,
    _ => throw ArgumentError('Unknown CoolAccessRetrievalPolicy value: $value'),
  };
}
