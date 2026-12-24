// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationTimePartConfig({
  /// The part of the time to keep.
  /// Possible values are: `YEAR`, `MONTH`, `DAY_OF_MONTH`, `DAY_OF_WEEK`, `WEEK_OF_YEAR`, `HOUR_OF_DAY`.
  required final pulumi.Input<String> partToExtract,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partToExtract': partToExtract};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partToExtract: pulumi.decodeInput(
        map['partToExtract'],
        pulumi.decodeString,
      ),
    );
  }
}
