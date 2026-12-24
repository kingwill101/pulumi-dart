import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of endpoint for the virtual endpoints.
enum VirtualEndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  readWrite("ReadWrite");

  static VirtualEndpointType fromValue(String value) => switch (value) {
    "ReadWrite" => .readWrite,
    _ => throw ArgumentError('Unknown VirtualEndpointType value: $value'),
  };
}
