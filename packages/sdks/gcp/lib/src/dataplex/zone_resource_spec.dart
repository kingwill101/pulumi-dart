// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneResourceSpec({
  /// Required. Immutable. The location type of the resources that are allowed to be attached to the assets within this zone. Possible values: LOCATION_TYPE_UNSPECIFIED, SINGLE_REGION, MULTI_REGION
  ///
  /// - - -
  required final pulumi.Input<String> locationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locationType': locationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationType: pulumi.decodeInput(
        map['locationType'],
        pulumi.decodeString,
      ),
    );
  }
}
