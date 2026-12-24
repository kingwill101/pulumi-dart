import 'package:pulumi/pulumi.dart' as pulumi;

/// The behavior of the endpoint filter. Currently only 'Include' is supported.
enum ConnectionMonitorEndpointFilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInclude("Include");

  static ConnectionMonitorEndpointFilterType fromValue(String value) =>
      switch (value) {
        "Include" => .valueInclude,
        _ => throw ArgumentError(
          'Unknown ConnectionMonitorEndpointFilterType value: $value',
        ),
      };
}
