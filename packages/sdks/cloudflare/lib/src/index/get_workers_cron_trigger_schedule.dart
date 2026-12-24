// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersCronTriggerSchedule({
  required final pulumi.Input<String> createdOn,
  required final pulumi.Input<String> cron,
  required final pulumi.Input<String> modifiedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'cron': cron,
      'modifiedOn': modifiedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      cron: pulumi.decodeInput(map['cron'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
    );
  }
}
