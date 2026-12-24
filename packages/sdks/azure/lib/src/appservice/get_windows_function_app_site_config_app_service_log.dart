// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFunctionAppSiteConfigAppServiceLog({
  /// The amount of disk space to use for logs.
  required final pulumi.Input<int> diskQuotaMb,

  /// After how many days backups is deleted.
  required final pulumi.Input<int> retentionPeriodDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskQuotaMb': diskQuotaMb,
      'retentionPeriodDays': retentionPeriodDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskQuotaMb: pulumi.decodeInput(map['diskQuotaMb'], pulumi.decodeInt),
      retentionPeriodDays: pulumi.decodeInput(
        map['retentionPeriodDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
