// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecResourcesReservationGenericResources({
  /// The Integer resources
  final pulumi.Input<List<String>?>? discreteResourcesSpecs,

  /// The String resources
  final pulumi.Input<List<String>?>? namedResourcesSpecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discreteResourcesSpecs': ?discreteResourcesSpecs,
      'namedResourcesSpecs': ?namedResourcesSpecs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discreteResourcesSpecs: pulumi.decodeOptionalInput(
        map['discreteResourcesSpecs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      namedResourcesSpecs: pulumi.decodeOptionalInput(
        map['namedResourcesSpecs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
