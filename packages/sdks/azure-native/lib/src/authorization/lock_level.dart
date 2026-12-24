import 'package:pulumi/pulumi.dart' as pulumi;

/// The level of the lock. Possible values are: NotSpecified, CanNotDelete, ReadOnly. CanNotDelete means authorized users are able to read and modify the resources, but not delete. ReadOnly means authorized users can only read from a resource, but they can't modify or delete it.
enum LockLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueCanNotDelete("CanNotDelete"),
  valueReadOnly("ReadOnly");

  static LockLevel fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "CanNotDelete" => .valueCanNotDelete,
    "ReadOnly" => .valueReadOnly,
    _ => throw ArgumentError('Unknown LockLevel value: $value'),
  };
}
