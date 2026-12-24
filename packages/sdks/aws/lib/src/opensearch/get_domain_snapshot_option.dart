// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainSnapshotOption({
  /// Hour during which the service takes an automated daily snapshot of the indices in the domain.
  required final pulumi.Input<int> automatedSnapshotStartHour,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatedSnapshotStartHour': automatedSnapshotStartHour,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatedSnapshotStartHour: pulumi.decodeInput(
        map['automatedSnapshotStartHour'],
        pulumi.decodeInt,
      ),
    );
  }
}
