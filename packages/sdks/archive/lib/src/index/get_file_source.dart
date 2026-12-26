import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFileSource({
  /// Add this content to the archive with `filename` as the filename.
  required final pulumi.Input<String> content,

  /// Set this as the filename when declaring a `source`.
  required final pulumi.Input<String> filename,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content, 'filename': filename};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      filename: pulumi.decodeInput(map['filename'], pulumi.decodeString),
    );
  }
}
