// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetV2PolicyDataRecovery({
  /// Maximum time between backups in minutes.
  required final pulumi.Input<int> timeBetweenBackupsInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timeBetweenBackupsInMinutes': timeBetweenBackupsInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeBetweenBackupsInMinutes: pulumi.decodeInput(
        map['timeBetweenBackupsInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
