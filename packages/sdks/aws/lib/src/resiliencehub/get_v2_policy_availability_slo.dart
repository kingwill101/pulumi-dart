import 'package:pulumi/pulumi.dart' as pulumi;

class const GetV2PolicyAvailabilitySlo({
  /// Availability target as a percentage.
  required final pulumi.Input<double> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(target: pulumi.decodeInput(map['target'], pulumi.decodeNumber));
  }
}
