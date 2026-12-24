import 'package:pulumi/pulumi.dart' as pulumi;

class const TmpfsOptionsResponse({
  /// Mention the Tmpfs size
  final pulumi.Input<int?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
    );
  }
}
