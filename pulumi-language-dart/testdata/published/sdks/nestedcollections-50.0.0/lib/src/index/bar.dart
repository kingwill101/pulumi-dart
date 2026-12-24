import 'package:pulumi/pulumi.dart' as pulumi;

class const Bar({required final pulumi.Input<String> prop}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prop': prop};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(prop: pulumi.decodeInput(map['prop'], pulumi.decodeString));
  }
}
