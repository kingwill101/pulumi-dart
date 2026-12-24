import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify what happens to the network interface when the VM is deleted
enum DeleteOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delete("Delete"),
  detach("Detach");

  static DeleteOptions fromValue(String value) => switch (value) {
    "Delete" => .delete,
    "Detach" => .detach,
    _ => throw ArgumentError('Unknown DeleteOptions value: $value'),
  };
}
