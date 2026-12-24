import 'package:pulumi/pulumi.dart' as pulumi;

/// Kafka Auth Type
enum AuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sERVICEACCOUNT("SERVICE_ACCOUNT"),
  kAFKAAPIKEY("KAFKA_API_KEY");

  static AuthType fromValue(String value) => switch (value) {
    "SERVICE_ACCOUNT" => .sERVICEACCOUNT,
    "KAFKA_API_KEY" => .kAFKAAPIKEY,
    _ => throw ArgumentError('Unknown AuthType value: $value'),
  };
}
