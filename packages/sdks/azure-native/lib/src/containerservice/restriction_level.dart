import 'package:pulumi/pulumi.dart' as pulumi;

/// The restriction level applied to the cluster's node resource group. If not specified, the default is 'Unrestricted'
enum RestrictionLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnrestricted("Unrestricted"),
  valueReadOnly("ReadOnly");

  static RestrictionLevel fromValue(String value) => switch (value) {
    "Unrestricted" => .valueUnrestricted,
    "ReadOnly" => .valueReadOnly,
    _ => throw ArgumentError('Unknown RestrictionLevel value: $value'),
  };
}
