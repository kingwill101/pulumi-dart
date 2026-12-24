import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies information about the gallery image version that you want to create or update.
class const GalleryImageVersion({
  /// This is the version of the gallery image.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
