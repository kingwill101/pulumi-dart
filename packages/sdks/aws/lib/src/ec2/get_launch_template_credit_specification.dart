// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateCreditSpecification({
  required final pulumi.Input<String> cpuCredits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuCredits': cpuCredits};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCredits: pulumi.decodeInput(map['cpuCredits'], pulumi.decodeString),
    );
  }
}
