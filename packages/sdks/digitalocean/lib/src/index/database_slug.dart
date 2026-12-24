import 'package:pulumi/pulumi.dart' as pulumi;

enum DatabaseSlug(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dB1VPCU1GB("db-s-1vcpu-1gb"),
  dB1VPCU2GB("db-s-1vcpu-2gb"),
  dB2VPCU4GB("db-s-2vcpu-4gb"),
  dB4VPCU8GB("db-s-4vcpu-8gb"),
  dB6VPCU16GB("db-s-6vcpu-16gb"),
  dB8VPCU32GB("db-s-8vcpu-32gb"),
  dB16VPCU64GB("db-s-16vcpu-64gb");

  static DatabaseSlug fromValue(String value) => switch (value) {
    "db-s-1vcpu-1gb" => .dB1VPCU1GB,
    "db-s-1vcpu-2gb" => .dB1VPCU2GB,
    "db-s-2vcpu-4gb" => .dB2VPCU4GB,
    "db-s-4vcpu-8gb" => .dB4VPCU8GB,
    "db-s-6vcpu-16gb" => .dB6VPCU16GB,
    "db-s-8vcpu-32gb" => .dB8VPCU32GB,
    "db-s-16vcpu-64gb" => .dB16VPCU64GB,
    _ => throw ArgumentError('Unknown DatabaseSlug value: $value'),
  };
}
