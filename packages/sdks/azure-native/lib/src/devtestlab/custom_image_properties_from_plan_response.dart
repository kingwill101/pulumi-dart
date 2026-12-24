// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for plan on a custom image.
class const CustomImagePropertiesFromPlanResponse({
  /// The id of the plan, equivalent to name of the plan
  final pulumi.Input<String?>? id,

  /// The offer for the plan from the marketplace image the custom image is derived from
  final pulumi.Input<String?>? offer,

  /// The publisher for the plan from the marketplace image the custom image is derived from
  final pulumi.Input<String?>? publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'offer': ?offer,
      'publisher': ?publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      offer: pulumi.decodeOptionalInput(map['offer'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
    );
  }
}
