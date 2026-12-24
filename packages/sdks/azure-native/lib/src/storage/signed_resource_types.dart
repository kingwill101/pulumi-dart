import 'package:pulumi/pulumi.dart' as pulumi;

/// The signed resource types that are accessible with the account SAS. Service (s): Access to service-level APIs; Container (c): Access to container-level APIs; Object (o): Access to object-level APIs for blobs, queue messages, table entities, and files.
enum SignedResourceTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueS("s"),
  valueC("c"),
  valueO("o");

  static SignedResourceTypes fromValue(String value) => switch (value) {
    "s" => .valueS,
    "c" => .valueC,
    "o" => .valueO,
    _ => throw ArgumentError('Unknown SignedResourceTypes value: $value'),
  };
}
