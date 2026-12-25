import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPostgresqlExtensionsMetadata({
  /// The category the extension belongs to.
  required final pulumi.Input<String> category,

  /// What the extension provides.
  required final pulumi.Input<String> description,

  /// The extension key, as passed to `name` on the extension resource.
  required final pulumi.Input<String> key,

  /// The human readable extension name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'description': description,
      'key': key,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
