import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceCollectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  iNSTANCEFLEET("INSTANCE_FLEET"),
  iNSTANCEGROUP("INSTANCE_GROUP");

  static InstanceCollectionType fromValue(String value) => switch (value) {
    "INSTANCE_FLEET" => .iNSTANCEFLEET,
    "INSTANCE_GROUP" => .iNSTANCEGROUP,
    _ => throw ArgumentError('Unknown InstanceCollectionType value: $value'),
  };
}
