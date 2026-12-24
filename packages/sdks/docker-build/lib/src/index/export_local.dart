import 'package:pulumi/pulumi.dart' as pulumi;

class const ExportLocal({
  /// Output path.
  required final pulumi.Input<String> dest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dest': dest};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(dest: pulumi.decodeInput(map['dest'], pulumi.decodeString));
  }
}
