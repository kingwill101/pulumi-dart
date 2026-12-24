// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Object to define snapshot and version action conditions.
class const DateAfterCreationResponse({
  /// Value indicating the age in days after creation
  required final pulumi.Input<double> daysAfterCreationGreaterThan,

  /// Value indicating the age in days after last blob tier change time. This property is only applicable for tierToArchive actions and requires daysAfterCreationGreaterThan to be set for snapshots and blob version based actions. The blob will be archived if both the conditions are satisfied.
  final pulumi.Input<double?>? daysAfterLastTierChangeGreaterThan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysAfterCreationGreaterThan': daysAfterCreationGreaterThan,
      'daysAfterLastTierChangeGreaterThan': ?daysAfterLastTierChangeGreaterThan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysAfterCreationGreaterThan: pulumi.decodeInput(
        map['daysAfterCreationGreaterThan'],
        pulumi.decodeNumber,
      ),
      daysAfterLastTierChangeGreaterThan: pulumi.decodeOptionalInput(
        map['daysAfterLastTierChangeGreaterThan'],
        pulumi.decodeNumber,
      ),
    );
  }
}
