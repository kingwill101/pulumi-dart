// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkflowsResultSchedule({
  required final pulumi.Input<String> cron,
  required final pulumi.Input<String> nextInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cron': cron, 'nextInstance': nextInstance};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cron: pulumi.decodeInput(map['cron'], pulumi.decodeString),
      nextInstance: pulumi.decodeInput(
        map['nextInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
