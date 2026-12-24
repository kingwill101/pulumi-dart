import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateMaintenanceOption({
  required final pulumi.Input<String> autoRecovery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoRecovery': autoRecovery};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRecovery: pulumi.decodeInput(
        map['autoRecovery'],
        pulumi.decodeString,
      ),
    );
  }
}
