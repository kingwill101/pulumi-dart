import 'package:pulumi/pulumi.dart' as pulumi;

/// Port type that needs to be matched.
enum PortType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSourcePort("SourcePort"),
  valueDestinationPort("DestinationPort");

  static PortType fromValue(String value) => switch (value) {
    "SourcePort" => .valueSourcePort,
    "DestinationPort" => .valueDestinationPort,
    _ => throw ArgumentError('Unknown PortType value: $value'),
  };
}
