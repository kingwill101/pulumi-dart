import 'package:pulumi/pulumi.dart' as pulumi;

/// The ownership role the application has on the resource types. The service owner role gives the application owner permissions. The limited owner role gives elevated permissions but does not allow all the permissions of a service owner, such as read/write on internal metadata.
enum Role(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serviceOwner("ServiceOwner"),
  limitedOwner("LimitedOwner");

  static Role fromValue(String value) => switch (value) {
    "ServiceOwner" => .serviceOwner,
    "LimitedOwner" => .limitedOwner,
    _ => throw ArgumentError('Unknown Role value: $value'),
  };
}
