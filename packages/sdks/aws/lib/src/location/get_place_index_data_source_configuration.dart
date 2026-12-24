import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPlaceIndexDataSourceConfiguration({
  required final pulumi.Input<String> intendedUse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'intendedUse': intendedUse};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intendedUse: pulumi.decodeInput(map['intendedUse'], pulumi.decodeString),
    );
  }
}
