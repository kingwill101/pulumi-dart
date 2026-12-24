// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AllFeaturesResponse({
  /// Expected value is 'AllFeatures'.
  required final pulumi.Input<String> filterType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterType': filterType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterType: pulumi.decodeInput(map['filterType'], pulumi.decodeString),
    );
  }
}
