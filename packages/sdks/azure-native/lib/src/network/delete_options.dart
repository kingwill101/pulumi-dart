import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify what happens to the public IP address when the VM using it is deleted
enum DeleteOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDelete("Delete"),
  valueDetach("Detach");

  static DeleteOptions fromValue(String value) => switch (value) {
    "Delete" => .valueDelete,
    "Detach" => .valueDetach,
    _ => throw ArgumentError('Unknown DeleteOptions value: $value'),
  };
}
