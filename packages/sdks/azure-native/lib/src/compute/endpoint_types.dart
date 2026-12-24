import 'package:pulumi/pulumi.dart' as pulumi;

/// This property allows you to specify the Endpoint type for which this profile is defining the access control for. Possible values are: 'WireServer' or 'IMDS'
enum EndpointTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWireServer("WireServer"),
  valueIMDS("IMDS");

  static EndpointTypes fromValue(String value) => switch (value) {
    "WireServer" => .valueWireServer,
    "IMDS" => .valueIMDS,
    _ => throw ArgumentError('Unknown EndpointTypes value: $value'),
  };
}
